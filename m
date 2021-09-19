From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmer fails to install on aarch64-darwin
Date: Sun, 19 Sep 2021 15:40:51 +0000
Message-ID: <138538.c922493658@nixpkgs.nixlore.dev>
In-Reply-To: <138538@nixpkgs.nixlore.dev>
References: <138538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138538#issuecomment-922493658
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gcc` as a `nativeBuildInput` changes the test failure output to a bunch of these:

```
Target: aarch64-apple-darwin
Configured with:
Thread model: posix
Supported LTO compression algorithms: zlib
gcc version 11.1.0 (GCC)
stdout: (1050:1)
  • instantiation failed with: Compilation error: Shared object file generator failed with:
stderr:Using built-in specs.
COLLECT_GCC=/nix/store/vqg6iy0drm9vrwx48yklg3a7i2p7k6g1-gcc-11.1.0/bin/gcc
COLLECT_LTO_WRAPPER=/nix/store/vqg6iy0drm9vrwx48yklg3a7i2p7k6g1-gcc-11.1.0/libexec/gcc/aarch64-apple-darwin/11.1.0/lto-wrapper
gcc: error: unrecognized command-line option '--target=arm64-apple-darwin'
```
