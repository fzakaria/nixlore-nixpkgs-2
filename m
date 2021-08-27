From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remarshal: use toPythonApplication
Date: Fri, 27 Aug 2021 13:02:59 +0000
Message-ID: <135897.c907186248@nixpkgs.nixlore.dev>
In-Reply-To: <135897@nixpkgs.nixlore.dev>
References: <135897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135897#issuecomment-907186248
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135897` at 71bbf438 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.remarshal
- python39Packages.remarshal

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/tools/remarshal/default.nix:24:0:
```
   |
24 |     description = "Convert between TOML, YAML and JSON";
   | ^
```
--------

Result of `nixpkgs-review pr 135897` at a42f5a0a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.remarshal
- python39Packages.remarshal

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/remarshal/default.nix:23:0:
```
   |
23 |     description = "Convert between TOML, YAML and JSON";
   | ^
```
