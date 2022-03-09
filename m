From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please add package for gnu/stubs-32.h
Date: Wed, 09 Mar 2022 21:04:44 +0000
Message-ID: <163376.c1063369654@nixpkgs.nixlore.dev>
In-Reply-To: <163376@nixpkgs.nixlore.dev>
References: <163376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163376#issuecomment-1063369654
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im on nixos-unstable. Its already provided by the `glibc_multi.dev` derivation

```
❯ nix-locate gnu/stubs-32.h
zig.out                                             448 r /nix/store/135516hhwj4isshq97dr3y05wv252072-zig-0.9.1/lib/zig/libc/include/generic-glibc/gnu/stubs-32.h
zig_0_8_1.out                                       448 r /nix/store/la412lscipj709va2gjb1fxq2iqblvl9-zig-0.8.1/lib/zig/libc/include/generic-glibc/gnu/stubs-32.h
(zulip.out)                                         449 r /nix/store/3wxmsgdxjwn25b7m1zxf0n2js7vr7f7b-glibc-2.33-108-dev/include/gnu/stubs-32.h
vscode-extensions.tiehuis.zig.out                   490 r /nix/store/0w4jppbyjf2x39nq6l8ir8zsqddmacdy-vscode-extension-tiehuis-zig-0.2.5/share/vscode/extensions/tiehuis.zig/zig-cache/lib/zig/libc/include/generic-glibc/gnu/stubs-32.h
(steam-run-native.out)                              537 r /nix/store/dhcjqsvr0kynlx39mpfqagkydgclcdlf-bootstrap-tools/include-glibc/gnu/stubs-32.h
remarkable-toolchain.out                            295 r /nix/store/b72saf0185jkppyhr6y8ddshmikv2ls8-remarkable-toolchain-3.1.2/sysroots/cortexa9hf-neon-remarkable-linux-gnueabi/usr/include/gnu/stubs-32.h
remarkable2-toolchain.out                           295 r /nix/store/fdnbgb8silbsbdlcszalwjvm1w2ml6sh-remarkable2-toolchain-3.1.2/sysroots/cortexa7hf-neon-remarkable-linux-gnueabi/usr/include/gnu/stubs-32.h
glibc_multi.dev                                       0 s /nix/store/m1mgv4kzqiisg94cq17pbc7rkf08wkh5-glibc-multi-2.33-108-dev/include/gnu/stubs-32.h

```
