From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.8.15 -> 0.9.0
Date: Thu, 22 Apr 2021 13:45:07 +0000
Message-ID: <120210.c824855204@nixpkgs.nixlore.dev>
In-Reply-To: <120210@nixpkgs.nixlore.dev>
References: <120210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120210#issuecomment-824855204
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120210` at eec1bf4b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- snapper
- snapper-gui

  14 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file 'data/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/snapper/default.nix:22:3:
```
   |
22 |   buildInputs = [
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(DESTDIR)/usr' doesn't match anything in file 'client/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file '/nix/store/wz6w2kmppspc5wksagj0jzqiq43502rz-snapper-0.9.0/lib/systemd/system/snapper-boot.timer'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file '/nix/store/wz6w2kmppspc5wksagj0jzqiq43502rz-snapper-0.9.0/lib/systemd/system/snapper-timeline.timer'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(DESTDIR)/usr' doesn't match anything in file 'pam/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'DESTDIR' doesn't match anything in file 'pam/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(DESTDIR)/usr' doesn't match anything in file 'scripts/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'DESTDIR' doesn't match anything in file 'zypp-plugin/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file '/nix/store/wz6w2kmppspc5wksagj0jzqiq43502rz-snapper-0.9.0/lib/systemd/system/snapper-cleanup.timer'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/snapper/default.nix:4:34:
```
  |
4 | , lvm2, pam, python, util-linux, fetchpatch, json_c, nixosTests
  |                                  ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file 'pam/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'DESTDIR' doesn't match anything in file 'client/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(DESTDIR)/usr' doesn't match anything in file 'zypp-plugin/Makefile.am'
Near pkgs/tools/misc/snapper/default.nix:62:0:
```
   |
62 |     description = "Tool for Linux filesystem snapshot management";
   | ^
```
--------

Result of `nixpkgs-review pr 120210` at eec1bf4b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- snapper
- snapper-gui
