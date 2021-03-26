From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-schema: 2021.2.1 -> 2021.3
Date: Fri, 26 Mar 2021 11:06:02 +0000
Message-ID: <117678.c808125473@nixpkgs.nixlore.dev>
In-Reply-To: <117678@nixpkgs.nixlore.dev>
References: <117678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117678#issuecomment-808125473
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117678` at 6d691f7b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dt-schema

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/tools/dt-schema/default.nix:30:0:
```
   |
30 |     description = "Tooling for devicetree validation using YAML and jsonschema";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/dt-schema/default.nix:33:5:
```
   |
33 |     license = with licenses; [ bsd2 gpl2 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 117678` at 6d691f7b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dt-schema

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/tools/dt-schema/default.nix:30:0:
```
   |
30 |     description = "Tooling for devicetree validation using YAML and jsonschema";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/dt-schema/default.nix:33:5:
```
   |
33 |     license = with licenses; [ bsd2 gpl2 ];
   |     ^
```
