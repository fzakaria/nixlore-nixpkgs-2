From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] libvpx: fix loongarch64-linux build
Date: Sun, 13 Dec 2026 09:27:33 +0000
Message-ID: <601759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601759
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213092733.xCPUi9JzKTwjIznJf7wlESHbKim1bgt1Oz3hCL31z7k@z>

```
configure flags: --prefix=/nix/store/mhxr4jqrjxr2vdxvlfj0fhh2i46mq249-libvpx-1.17.0 --enable-vp8 --enable-vp8-encoder --enable-vp8-decoder --enable-vp9 --enable-vp9-encoder --enable-vp9-decoder --disable-extra-warnings --disable-werror --disable-install-docs --enable-install-bins --enable-install-libs --disable-install-srcs --disable-debug --disable-gprof --disable-gcov --enable-pic --enable-optimizations --enable-runtime-cpu-detect --disable-thumb --enable-libs --enable-examples --disable-docs --as=yasm --size-limit=5120x3200 --disable-codec-srcs --disable-debug-libs --disable-dequant-tokens --disable-dc-recon --enable-postproc --enable-vp9-postproc --enable-multithread --disable-internal-stats --enable-spatial-resampling --disable-realtime-only --disable-onthefly-bitpacking --disable-error-concealment --enable-shared --disable-small --disable-postproc-visualizer --disable-unit-tests --enable-webm-io --enable-libyuv --disable-decode-perf-tests --disable-encode-perf-tests --disable-multi-res-encoding --enable-temporal-denoising --enable-vp9-temporal-denoising --disable-coefficient-range-checking --enable-vp9-highbitdepth --disable-experimental --target=generic-gnu ''
  enabling vp8
  enabling vp9
...
  enabling vp9_highbitdepth
  disabling experimental
Unknown option "".
See ./configure --help for available options.
```
https://hydra.nix4loong.cn/build/64212/step/6/log

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] loongarch64-linux
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601759
base-commit: 1ace10509c2afaa712a1a824007a2e0aee182d93
