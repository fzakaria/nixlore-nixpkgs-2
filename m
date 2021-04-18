From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Sun, 18 Apr 2021 19:40:12 +0000
Message-ID: <119018.c822048562@nixpkgs.nixlore.dev>
In-Reply-To: <119018@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#issuecomment-822048562
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me, macos 10.14.

```
builder for '/nix/store/6a88aqmhd2gr1c4j2nqk9j85n991cb37-astc-encoder-2.5.drv' failed with exit code 2; last 10 log lines:
  [ 61%] Building CXX object Source/CMakeFiles/astcenc-sse2-static.dir/astcenc_platform_isa_detection.cpp.o
  [ 64%] Building CXX object Source/CMakeFiles/astcenc-sse2-static.dir/astcenc_quantization.cpp.o
  [ 67%] Building CXX object Source/CMakeFiles/astcenc-sse2-static.dir/astcenc_symbolic_physical.cpp.o
  [ 70%] Building CXX object Source/CMakeFiles/astcenc-sse2-static.dir/astcenc_weight_align.cpp.o
  [ 73%] Building CXX object Source/CMakeFiles/astcenc-sse2-static.dir/astcenc_weight_quant_xfer_tables.cpp.o
  [ 76%] Linking CXX static library libastcenc-sse2-static.a
  Error running link command: No such file or directory
  make[2]: *** [Source/CMakeFiles/astcenc-sse2-static.dir/build.make:464: Source/libastcenc-sse2-static.a] Error 2
  make[1]: *** [CMakeFiles/Makefile2:115: Source/CMakeFiles/astcenc-sse2-static.dir/all] Error 2
  make: *** [Makefile:171: all] Error 2
```

edit: I think it's trying to find `ranlib`.
