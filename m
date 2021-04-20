From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.kaitaistruct: add compression functionality
Date: Tue, 20 Apr 2021 22:56:17 +0000
Message-ID: <119992.c823652207@nixpkgs.nixlore.dev>
In-Reply-To: <119992@nixpkgs.nixlore.dev>
References: <119992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119992#issuecomment-823652207
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119992` at c945dbb8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- mitmproxy (python38Packages.mitmproxy)
- python38Packages.kaitaistruct
- python39Packages.kaitaistruct
- python39Packages.mitmproxy

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/kaitaistruct/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/kaitaistruct/default.nix:36:0:
```
   |
36 |     description = "Kaitai Struct: runtime library for Python";
   | ^
```
--------

Result of `nixpkgs-review pr 119992` at c945dbb8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- mitmproxy (python38Packages.mitmproxy)
- python38Packages.kaitaistruct
- python39Packages.kaitaistruct
- python39Packages.mitmproxy

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/kaitaistruct/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/kaitaistruct/default.nix:36:0:
```
   |
36 |     description = "Kaitai Struct: runtime library for Python";
   | ^
```
