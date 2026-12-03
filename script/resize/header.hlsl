Texture2D src : register(t0);
cbuffer constant0 : register(b0) {
	float zoom, inv_zoom, width_f;
	float do_gamma_f;
};
const static int width = int(width_f);
const static bool do_gamma = do_gamma_f != 0;
float4 to_lin(float4 p)
{
	if (!do_gamma) return p;
	float3 c = p.a != 0 ? p.rgb / p.a : 0;
	static const float4 K = { 0.055, 1 / 1.055, 1 / 12.92, 0.04045 };
	c = abs(c) <= K.w ? K.z * c : sign(c) * pow((abs(c) + K.x) * K.y, 2.4);
	return float4(c * p.a, p.a);
}
float4 from_lin(float4 p)
{
	if (!do_gamma) return p;
	float3 c = p.a != 0 ? p.rgb / p.a : 0;
	static const float4 K = { 0.055, 1.055, 12.92, 0.0031308 };
	c = abs(c) <= K.w ? K.z * c : sign(c) * (K.y * pow(abs(c), 1 / 2.4) - K.x);
	return float4(c * p.a, p.a);
}
float4 load(int x, int y)
{
	return src[uint2(clamp(x, 0, width - 1), y)];
}
