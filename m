From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pycdio: 2.1.0 -> 2.1.1
Date: Sun, 22 Aug 2021 16:07:43 +0000
Message-ID: <135263.c903291672@nixpkgs.nixlore.dev>
In-Reply-To: <135263@nixpkgs.nixlore.dev>
References: <135263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135263#issuecomment-903291672
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135263` at 54c1ca1c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.pycdio
- python39Packages.pycdio
- whipper

  4 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'runtime_library_dirs=runtime_lib_dirs' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pycdio/default.nix:42:0:
```
   |
42 |     description = "Wrapper around libcdio (CD Input and Control library)";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pycdio/default.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'include_dirs=include_dirs' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pycdio/default.nix:42:0:
```
   |
42 |     description = "Wrapper around libcdio (CD Input and Control library)";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'library_dirs=library_dirs' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pycdio/default.nix:42:0:
```
   |
42 |     description = "Wrapper around libcdio (CD Input and Control library)";
   | ^
```
--------

Result of `nixpkgs-review pr 135263` at 54c1ca1c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.pycdio
- python39Packages.pycdio
- whipper

  4 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'library_dirs=library_dirs' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pycdio/default.nix:42:0:
```
   |
42 |     description = "Wrapper around libcdio (CD Input and Control library)";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pycdio/default.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'runtime_library_dirs=runtime_lib_dirs' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pycdio/default.nix:42:0:
```
   |
42 |     description = "Wrapper around libcdio (CD Input and Control library)";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'include_dirs=include_dirs' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pycdio/default.nix:42:0:
```
   |
42 |     description = "Wrapper around libcdio (CD Input and Control library)";
   | ^
```
