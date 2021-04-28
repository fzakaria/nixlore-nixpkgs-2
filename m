From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Wed, 28 Apr 2021 21:47:08 +0000
Message-ID: <121083.c828801688@nixpkgs.nixlore.dev>
In-Reply-To: <121083@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#issuecomment-828801688
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121083` at fbf98532 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnupg23

  9 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin' doesn't match anything in file 'doc/examples/systemd-user/gpg-agent-browser.socket'
Near pkgs/tools/security/gnupg/23.nix:86:0:
```
   |
86 |     description = "Modern (2.1) release of the GNU Privacy Guard, a GPL OpenPGP implementation";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/gnupg/23.nix:35:5:
```
   |
35 |     ./0001-dirmngr-Only-use-SKS-pool-CA-for-SKS-pool.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/gnupg/23.nix:36:5:
```
   |
36 |     ./tests-add-test-cases-for-import-without-uid.patch
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin' doesn't match anything in file 'doc/examples/systemd-user/gpg-agent-extra.socket'
Near pkgs/tools/security/gnupg/23.nix:86:0:
```
   |
86 |     description = "Modern (2.1) release of the GNU Privacy Guard, a GPL OpenPGP implementation";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin' doesn't match anything in file 'doc/examples/systemd-user/gpg-agent-ssh.socket'
Near pkgs/tools/security/gnupg/23.nix:86:0:
```
   |
86 |     description = "Modern (2.1) release of the GNU Privacy Guard, a GPL OpenPGP implementation";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin' doesn't match anything in file 'doc/examples/systemd-user/dirmngr.socket'
Near pkgs/tools/security/gnupg/23.nix:86:0:
```
   |
86 |     description = "Modern (2.1) release of the GNU Privacy Guard, a GPL OpenPGP implementation";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/security/gnupg/23.nix:1:13:
```
  |
1 | { fetchurl, fetchpatch, lib, stdenv, pkg-config, libgcrypt, libassuan, libksba
  |             ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/gnupg/23.nix:34:5:
```
   |
34 |     ./gnupg23-fix-libusb-include-path.patch
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin' doesn't match anything in file 'doc/examples/systemd-user/gpg-agent.socket'
Near pkgs/tools/security/gnupg/23.nix:86:0:
```
   |
86 |     description = "Modern (2.1) release of the GNU Privacy Guard, a GPL OpenPGP implementation";
   | ^
```
