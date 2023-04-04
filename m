From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Tue, 04 Apr 2023 12:56:55 +0000
Message-ID: <212799.c1495926016@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1495926016
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll just leave this here for now:
```
ldd /run/current-system/sw/lib/gstreamer-1.0/libgsticamerasrc.so
	linux-vdso.so.1 (0x00007f336502a000)
	libgstallocators-1.0.so.0 => /nix/store/sns39igm2zidkaibkaxcf5kj1g45pq5i-gst-plugins-base-1.20.3/lib/libgstallocators-1.0.so.0 (0x00007f3364fe3000)
	libgstvideo-1.0.so.0 => /nix/store/sns39igm2zidkaibkaxcf5kj1g45pq5i-gst-plugins-base-1.20.3/lib/libgstvideo-1.0.so.0 (0x00007f3364f19000)
	libgsticamerainterface-1.0.so.1 => /nix/store/6dxxglqkkann38nwzzwp8vzkvv0anx18-icamerasrc-unstable-2023-03-09/lib/libgsticamerainterface-1.0.so.1 (0x00007f3364f14000)
	libgstbase-1.0.so.0 => /nix/store/18y1a9hr56dx4cz7rpl59s8b8swlb5mr-gstreamer-1.20.3/lib/libgstbase-1.0.so.0 (0x00007f3364e8d000)
	libgstcontroller-1.0.so.0 => /nix/store/18y1a9hr56dx4cz7rpl59s8b8swlb5mr-gstreamer-1.20.3/lib/libgstcontroller-1.0.so.0 (0x00007f3364e79000)
	libgstreamer-1.0.so.0 => /nix/store/18y1a9hr56dx4cz7rpl59s8b8swlb5mr-gstreamer-1.20.3/lib/libgstreamer-1.0.so.0 (0x00007f3364d28000)
	libgobject-2.0.so.0 => /nix/store/5fk74drrnrhgmcwxvsnmv2lx1srgdfkp-glib-2.74.5/lib/libgobject-2.0.so.0 (0x00007f3364cc7000)
	libglib-2.0.so.0 => /nix/store/5fk74drrnrhgmcwxvsnmv2lx1srgdfkp-glib-2.74.5/lib/libglib-2.0.so.0 (0x00007f3364b8b000)
	libdrm_intel.so.1 => /nix/store/wm7z7ny9p30471bgws2sh9zxrvxdmc9j-libdrm-2.4.115/lib/libdrm_intel.so.1 (0x00007f3364b65000)
	libdrm.so.2 => /nix/store/wm7z7ny9p30471bgws2sh9zxrvxdmc9j-libdrm-2.4.115/lib/libdrm.so.2 (0x00007f3364b4c000)
	libcamhal.so => /nix/store/35qybxcij7ak51m804b8snn9gzcm5z3j-ipu6-camera-hal-unstable-2023-02-08/lib/libcamhal.so (0x00007f3364600000)
	libstdc++.so.6 => /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib/libstdc++.so.6 (0x00007f3364200000)
	libm.so.6 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libm.so.6 (0x00007f3364a6c000)
	libc.so.6 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6 (0x00007f3363e00000)
	libgcc_s.so.1 => /nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib/libgcc_s.so.1 (0x00007f3364a49000)
	liborc-0.4.so.0 => /nix/store/vv845kr9gzpm9ixk0z7nn607gdpzfi2g-orc-0.4.33/lib/liborc-0.4.so.0 (0x00007f3364567000)
	libgmodule-2.0.so.0 => /nix/store/5fk74drrnrhgmcwxvsnmv2lx1srgdfkp-glib-2.74.5/lib/libgmodule-2.0.so.0 (0x00007f3364a42000)
	libunwind.so.8 => /nix/store/n67pfjnhhxb495kjjhgwplb21fhs8i0d-libunwind-1.6.2/lib/libunwind.so.8 (0x00007f3364a28000)
	libdw.so.1 => /nix/store/q40pj3swjqgsjql70l548pq1snbk7n6w-elfutils-0.189/lib/libdw.so.1 (0x00007f33644ca000)
	libffi.so.8 => /nix/store/gy3i9akr5w2dqdzjijcn0nv1df93bnw8-libffi-3.4.4/lib/libffi.so.8 (0x00007f3364a19000)
	libpcre2-8.so.0 => /nix/store/d1i7s6kv9qb6bbnzc0m27lzrrrmhlixn-pcre2-10.42/lib/libpcre2-8.so.0 (0x00007f336442f000)
	libpciaccess.so.0 => /nix/store/kldzcblc7z1hgm80gj3g20kivd4zm36j-libpciaccess-0.16/lib/libpciaccess.so.0 (0x00007f3364a0d000)
	libdl.so.2 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libdl.so.2 (0x00007f3364a08000)
	libexpat.so.1 => /nix/store/hlvahl71n1jjdr7jlqpxwzcjpb6kwaf9-expat-2.5.0/lib/libexpat.so.1 (0x00007f33649db000)
	librt.so.1 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/librt.so.1 (0x00007f33649d6000)
	libia_cca.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_cca.so (0x00007f33641e7000)
	libia_aiq.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_aiq.so (0x00007f3364126000)
	libia_aiqb_parser.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_aiqb_parser.so (0x00007f33649cc000)
	libia_cmc_parser.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_cmc_parser.so (0x00007f336410e000)
	libia_exc.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_exc.so (0x00007f3364427000)
	libia_mkn.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_mkn.so (0x00007f3364108000)
	libia_emd_decoder.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_emd_decoder.so (0x00007f3364103000)
	libia_nvm.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_nvm.so (0x00007f33640fd000)
	libia_log.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_log.so (0x00007f33640f6000)
	libia_dvs.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_dvs.so (0x00007f33640d6000)
	libia_coordinate.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_coordinate.so (0x00007f33640d1000)
	libia_ltm.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_ltm.so (0x00007f33640a0000)
	libia_lard.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_lard.so (0x00007f336409b000)
	libia_isp_bxt.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libia_isp_bxt.so (0x00007f3364065000)
	libbroxton_ia_pal.so => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libbroxton_ia_pal.so (0x00007f3363a00000)
	libgcss.so.0 => /nix/store/zydi4jn6h9hp80d37dvp8wyw9r5azc1k-ipu6-camera-bin-unstable-2023-02-08/lib/libgcss.so.0 (0x00007f3363992000)
	/nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib64/ld-linux-x86-64.so.2 (0x00007f336502c000)
	liblzma.so.5 => /nix/store/skd2pbqccdddfxv3spqq0qlpcp4a7f8w-xz-5.4.1/lib/liblzma.so.5 (0x00007f3364036000)
	libelf.so.1 => /nix/store/q40pj3swjqgsjql70l548pq1snbk7n6w-elfutils-0.189/lib/libelf.so.1 (0x00007f3364019000)
	libz.so.1 => /nix/store/xfkzh15vxmxhiza2s2din1az0vzfaf56-zlib-1.2.13/lib/libz.so.1 (0x00007f3363de2000)
	libzstd.so.1 => /nix/store/scl69wk3mswn05bhdxwvrlbkvq53a5ib-zstd-1.5.4/lib/libzstd.so.1 (0x00007f33638cb000)
	libbz2.so.1 => /nix/store/fhy0p7rapikn15bx7rv797k7fl0shm7n-bzip2-1.0.8/lib/libbz2.so.1 (0x00007f33638b8000)
	libpthread.so.0 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libpthread.so.0 (0x00007f3364014000)
	libia_bcomp.so => not found
	libia_ccat.so => not found
```
