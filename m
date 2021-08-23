From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.pyacoustid: 1.2.0 -> 1.2.1
Date: Mon, 23 Aug 2021 19:20:05 +0000
Message-ID: <135378.c904054083@nixpkgs.nixlore.dev>
In-Reply-To: <135378@nixpkgs.nixlore.dev>
References: <135378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135378#issuecomment-904054083
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135378` at 65004d88 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- python38Packages.pyacoustid
- python39Packages.pyacoustid

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyacoustid/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyacoustid/default.nix:27:0:
```
   |
27 |     description = "Bindings for Chromaprint acoustic fingerprinting";
   | ^
```
--------

Result of `nixpkgs-review pr 135378` at 65004d88 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- python38Packages.pyacoustid
- python39Packages.pyacoustid

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyacoustid/default.nix:27:0:
```
   |
27 |     description = "Bindings for Chromaprint acoustic fingerprinting";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyacoustid/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
