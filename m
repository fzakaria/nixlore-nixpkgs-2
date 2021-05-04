From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: 4.8 -> 4.9
Date: Tue, 04 May 2021 12:28:38 +0000
Message-ID: <121683.c831903747@nixpkgs.nixlore.dev>
In-Reply-To: <121683@nixpkgs.nixlore.dev>
References: <121683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121683#issuecomment-831903747
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121683` at e5e5689e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bat-extras.batwatch
- entr

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/clear' doesn't match anything in file 'entr.c'
Near pkgs/tools/misc/entr/default.nix:26:0:
```
   |
26 |     description = "Run arbitrary commands when files change";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/clear' doesn't match anything in file 'entr.1'
Near pkgs/tools/misc/entr/default.nix:26:0:
```
   |
26 |     description = "Run arbitrary commands when files change";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'Makefile.bsd'
Near pkgs/tools/misc/entr/default.nix:26:0:
```
   |
26 |     description = "Run arbitrary commands when files change";
   | ^
```
--------

Result of `nixpkgs-review pr 121683` at e5e5689e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bat-extras.batwatch
- entr

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/clear' doesn't match anything in file 'entr.1'
Near pkgs/tools/misc/entr/default.nix:26:0:
```
   |
26 |     description = "Run arbitrary commands when files change";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/clear' doesn't match anything in file 'entr.c'
Near pkgs/tools/misc/entr/default.nix:26:0:
```
   |
26 |     description = "Run arbitrary commands when files change";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'Makefile.bsd'
Near pkgs/tools/misc/entr/default.nix:26:0:
```
   |
26 |     description = "Run arbitrary commands when files change";
   | ^
```
