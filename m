From: "energizah" <energizah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Sat, 07 Nov 2020 23:12:47 +0000
Message-ID: <101933.c723506913@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-723506913
X-GitHub-Login: energizah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar

> @energizah did you try using GLMakie.jl with the julia build of this PR?

Yeah but it didn't work.
```

% sudo lspci | rg VGA
00:02.0 VGA compatible controller: Intel Corporation HD Graphics 530 (rev 06)
```
```
(jlplot) pkg> add GLMakie
  Resolving package versions...
  Installed isoband_jll ─────────────── v0.2.2+0
  Installed EarCut_jll ──────────────── v2.1.5+1
  Installed Libiconv_jll ────────────── v1.16.0+7
  Installed Xorg_libXinerama_jll ────── v1.1.4+4
  Installed Xorg_libXfixes_jll ──────── v5.0.3+4
  Installed Xorg_libxcb_jll ─────────── v1.13.0+3
  Installed GridLayoutBase ──────────── v0.4.1
  Installed GLMakie ─────────────────── v0.1.14
  Installed FriBidi_jll ─────────────── v1.0.5+6
  Installed OpenSSL_jll ─────────────── v1.1.1+6
  Installed Xorg_libX11_jll ─────────── v1.6.9+4
  Installed Xorg_libXext_jll ────────── v1.3.4+4
  Installed Xorg_xtrans_jll ─────────── v1.4.0+3
  Installed Ogg_jll ─────────────────── v1.3.4+2
  Installed libvorbis_jll ───────────── v1.3.6+6
  Installed FFMPEG ──────────────────── v0.4.0
  Installed ImageIO ─────────────────── v0.3.1
  Installed Packing ─────────────────── v0.4.1
  Installed Xorg_libpthread_stubs_jll ─ v0.1.0+3
  Installed libpng_jll ──────────────── v1.6.37+6
  Installed XSLT_jll ────────────────── v1.1.33+4
  Installed x264_jll ────────────────── v2020.7.14+2
  Installed ShaderAbstractions ──────── v0.2.3
  Installed FreeTypeAbstraction ─────── v0.8.1
  Installed libass_jll ──────────────── v0.14.0+4
  Installed LAME_jll ────────────────── v3.100.0+3
  Installed Libgpg_error_jll ────────── v1.36.0+3
  Installed Isoband ─────────────────── v0.1.1
  Installed GLFW_jll ────────────────── v3.3.2+1
  Installed Xorg_libXi_jll ──────────── v1.7.10+4
  Installed GLFW ────────────────────── v3.4.0
  Installed FreeType ────────────────── v3.0.1
  Installed Xorg_libXrandr_jll ──────── v1.5.2+4
  Installed FreeType2_jll ───────────── v2.10.1+5
  Installed XML2_jll ────────────────── v2.9.10+3
  Installed Xorg_libXcursor_jll ─────── v1.2.0+4
  Installed Xorg_libXdmcp_jll ───────── v1.1.3+4
  Installed PNGFiles ────────────────── v0.3.2
  Installed Bzip2_jll ───────────────── v1.0.6+5
  Installed Libgcrypt_jll ───────────── v1.8.5+4
  Installed FFMPEG_jll ──────────────── v4.3.1+4
  Installed Zlib_jll ────────────────── v1.2.11+18
  Installed MeshIO ──────────────────── v0.4.3
  Installed x265_jll ────────────────── v3.0.0+3
  Installed LibVPX_jll ──────────────── v1.9.0+1
  Installed Animations ──────────────── v0.4.1
  Installed Opus_jll ────────────────── v1.3.1+3
  Installed Xorg_libXrender_jll ─────── v0.9.10+4
  Installed PolygonOps ──────────────── v0.1.1
  Installed libfdk_aac_jll ──────────── v0.1.6+4
  Installed Xorg_libXau_jll ─────────── v1.0.9+4
  Installed IntervalSets ────────────── v0.5.1
  Installed GeometryBasics ──────────── v0.3.3
  Installed Libglvnd_jll ────────────── v1.3.0+3
  Installed AbstractPlotting ────────── v0.13.5
Downloading artifact: Libiconv
Downloading artifact: Xorg_libXinerama
Downloading artifact: isoband
Downloading artifact: Xorg_libXfixes
Downloading artifact: EarCut
Downloading artifact: Xorg_libxcb
Downloading artifact: Xorg_libXext
Downloading artifact: FriBidi
Downloading artifact: Xorg_libX11
Downloading artifact: Xorg_xtrans
Downloading artifact: Ogg
Downloading artifact: libvorbis
Downloading artifact: OpenSSL
Downloading artifact: libpng
Downloading artifact: Xorg_libpthread_stubs
Downloading artifact: XSLT
Downloading artifact: x264
Downloading artifact: libass
Downloading artifact: LAME
Downloading artifact: Libgpg_error
Downloading artifact: Xorg_libXi
Downloading artifact: GLFW
Downloading artifact: Xorg_libXrandr
Downloading artifact: FreeType2
Downloading artifact: Xorg_libXcursor
Downloading artifact: XML2
Downloading artifact: Xorg_libXdmcp
Downloading artifact: Bzip2
Downloading artifact: Libgcrypt
Downloading artifact: Zlib
Downloading artifact: FFMPEG
Downloading artifact: x265
Downloading artifact: LibVPX
Downloading artifact: Opus
Downloading artifact: Xorg_libXrender
Downloading artifact: libfdk_aac
Downloading artifact: Xorg_libXau
Downloading artifact: Libglvnd
Updating `~/tmp/jlplot/Project.toml`
  [e9467ef8] + GLMakie v0.1.14
Updating `~/tmp/jlplot/Manifest.toml`
  [537997a7] + AbstractPlotting v0.13.5
  [27a7e980] + Animations v0.4.1
  [6e34b625] + Bzip2_jll v1.0.6+5
  [fa961155] + CEnum v0.4.1
  [a2cac450] + ColorBrewer v0.4.0
  [35d6a980] + ColorSchemes v3.10.1
  [c3611d14] + ColorVectorSpace v0.8.6
  [e2d170a0] + DataValueInterfaces v1.0.0
  [5ae413db] + EarCut_jll v2.1.5+1
  [da5c29d0] + EllipsisNotation v0.4.0
  [c87230d0] + FFMPEG v0.4.0
  [b22a6f82] + FFMPEG_jll v4.3.1+4
  [5789e2e9] + FileIO v1.4.4
  [59287772] + Formatting v0.4.1
  [b38be410] + FreeType v3.0.1
  [d7e528f0] + FreeType2_jll v2.10.1+5
  [663a7486] + FreeTypeAbstraction v0.8.1
  [559328eb] + FriBidi_jll v1.0.5+6
  [f7f18e0c] + GLFW v3.4.0
  [0656b61e] + GLFW_jll v3.3.2+1
  [e9467ef8] + GLMakie v0.1.14
  [5c1252a2] + GeometryBasics v0.3.3
  [a2bd30eb] + Graphics v1.0.2
  [3955a311] + GridLayoutBase v0.4.1
  [a09fc81d] + ImageCore v0.8.18
  [82e4d734] + ImageIO v0.3.1
  [8197267c] + IntervalSets v0.5.1
  [f1662d9f] + Isoband v0.1.1
  [82899510] + IteratorInterfaceExtensions v1.0.0
  [c1c5ebd0] + LAME_jll v3.100.0+3
  [dd192d2f] + LibVPX_jll v1.9.0+1
  [d4300ac3] + Libgcrypt_jll v1.8.5+4
  [7e76a0d4] + Libglvnd_jll v1.3.0+3
  [7add5ba3] + Libgpg_error_jll v1.36.0+3
  [94ce4f54] + Libiconv_jll v1.16.0+7
  [dbb5928d] + MappedArrays v0.3.0
  [7eb4fadd] + Match v1.1.0
  [7269a6da] + MeshIO v0.4.3
  [66fc600b] + ModernGL v1.1.2
  [e94cdb99] + MosaicViews v0.2.4
  [77ba4419] + NaNMath v0.3.4
  [510215fc] + Observables v0.3.2
  [e7412a2a] + Ogg_jll v1.3.4+2
  [458c3c95] + OpenSSL_jll v1.1.1+6
  [91d4177d] + Opus_jll v1.3.1+3
  [f57f5aa1] + PNGFiles v0.3.2
  [19eb6ba3] + Packing v0.4.1
  [5432bcbf] + PaddedViews v0.5.6
  [995b91a9] + PlotUtils v1.0.7
  [647866c9] + PolygonOps v0.1.1
  [65257c39] + ShaderAbstractions v0.2.3
  [73760f76] + SignedDistanceFields v0.4.0
  [09ab397b] + StructArrays v0.4.4
  [3783bdb8] + TableTraits v1.0.0
  [bd369af6] + Tables v1.1.0
  [1cfade01] + UnicodeFun v0.4.1
  [02c8fc9c] + XML2_jll v2.9.10+3
  [aed1982a] + XSLT_jll v1.1.33+4
  [4f6342f7] + Xorg_libX11_jll v1.6.9+4
  [0c0b7dd1] + Xorg_libXau_jll v1.0.9+4
  [935fb764] + Xorg_libXcursor_jll v1.2.0+4
  [a3789734] + Xorg_libXdmcp_jll v1.1.3+4
  [1082639a] + Xorg_libXext_jll v1.3.4+4
  [d091e8ba] + Xorg_libXfixes_jll v5.0.3+4
  [a51aa0fd] + Xorg_libXi_jll v1.7.10+4
  [d1454406] + Xorg_libXinerama_jll v1.1.4+4
  [ec84b674] + Xorg_libXrandr_jll v1.5.2+4
  [ea2f1a96] + Xorg_libXrender_jll v0.9.10+4
  [14d82f49] + Xorg_libpthread_stubs_jll v0.1.0+3
  [c7cfdc94] + Xorg_libxcb_jll v1.13.0+3
  [c5fb5394] + Xorg_xtrans_jll v1.4.0+3
  [83775a58] + Zlib_jll v1.2.11+18
  [9a68df92] + isoband_jll v0.2.2+0
  [0ac62f75] + libass_jll v0.14.0+4
  [f638f0a6] + libfdk_aac_jll v0.1.6+4
  [b53b4c65] + libpng_jll v1.6.37+6
  [f27f6e37] + libvorbis_jll v1.3.6+6
  [1270edf5] + x264_jll v2020.7.14+2
  [dfaa095f] + x265_jll v3.0.0+3
   Building GLMakie → `~/.julia/packages/GLMakie/9pp6B/deps/build.log`
┌ Error: Error building `GLMakie`: 
│ init error of GLFW
│ ERROR: LoadError: OpenGL/GLFW wasn't installed correctly. This likely means,
│ you don't have an OpenGL capable Graphic Card,
│ you don't have the newest video driver installed,
│ or the GLFW build failed. If you're on linux and `]build` GLFW failed,
│ try manually adding `sudo apt-get install libglfw3` and then `]build GLMakie`.
│ If you're on a headless server, you still need to install x-server and
│ proper GPU drivers. You can take inspiration from this article
│ on how to get Makie running on a headless system:
│ https://nextjournal.com/sdanisch/makie-1.0
│ If you don't have a GPU, there is also a Cairo software backend
│ for Makie which you can use:
│ https://github.com/JuliaPlots/CairoMakie.jl.
│ Please check the below error and open an issue at:
│ https://github.com/JuliaPlots/GLMakie.jl.
│ After you fixed your OpenGL install, please run `]build GLMakie` again!
│ GLMakie will still load, but will be disabled as a default backend for Makie
│ 
│ Stacktrace:
│  [1] error(::String) at /nix/store/lkviqn14m8cd35m1y9y7bc3iy148f515-julia-1.5.2/lib/julia/sys.so:?
│  [2] top-level scope at /home/user/.julia/packages/GLMakie/9pp6B/deps/build.jl:63
│  [3] include(::String) at ./client.jl:457
│  [4] top-level scope at none:5
│ in expression starting at /home/user/.julia/packages/GLMakie/9pp6B/deps/build.jl:31
│ caused by [exception 1]
│ GLFWError (API_UNAVAILABLE): GLX: No GLXFBConfigs returned
│ Stacktrace:
│  [1] _ErrorCallbackWrapper(::Int32, ::Cstring) at /home/user/.julia/packages/GLFW/CBo9c/src/callback.jl:43
│  [2] CreateWindow(::Int64, ::Int64, ::String, ::GLFW.Monitor, ::GLFW.Window) at /home/user/.julia/packages/GLFW/CBo9c/src/glfw3.jl:499
│  [3] GLFW.Window(; name::String, resolution::Tuple{Int64,Int64}, debugging::Bool, major::Int64, minor::Int64, windowhints::Array{Tuple{UInt32,Int64},1}, contexthints::Array{Tuple{UInt32,Integer},1}, visible::Bool, focus::Bool, fullscreen::Bool, monitor::Nothing, share::GLFW.Window) at /home/user/.julia/packages/GLFW/CBo9c/src/glfw3.jl:344
│  [4] top-level scope at /home/user/.julia/packages/GLMakie/9pp6B/deps/build.jl:34
│  [5] include(::String) at ./client.jl:457
│  [6] top-level scope at none:5
└ @ Pkg.Operations /build/source/usr/share/julia/stdlib/v1.5/Pkg/src/Operations.jl:949
```
