From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsnapshot: 1.4.3 -> 1.4.4
Date: Tue, 14 Sep 2021 08:58:54 +0000
Message-ID: <137772.c918954591@nixpkgs.nixlore.dev>
In-Reply-To: <137772@nixpkgs.nixlore.dev>
References: <137772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137772#issuecomment-918954591
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137772` at bcfd20bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rsnapshot

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/backup/rsnapshot/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/pod2man' doesn't match anything in file 'Makefile.in'
Near pkgs/tools/backup/rsnapshot/default.nix:23:0:
```
   |
23 |     description = "A filesystem snapshot utility for making backups of local and remote systems";
   | ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/backup/rsnapshot/default.nix:17:3:
```
   |
17 |   patchPhase = ''
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/tools/backup/rsnapshot/default.nix:14:3:
```
   |
14 |   configureFlags = [ "--sysconfdir=/etc --prefix=/" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 137772` at bcfd20bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rsnapshot

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/backup/rsnapshot/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/backup/rsnapshot/default.nix:17:3:
```
   |
17 |   patchPhase = ''
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/tools/backup/rsnapshot/default.nix:14:3:
```
   |
14 |   configureFlags = [ "--sysconfdir=/etc --prefix=/" ];
   |   ^
```
