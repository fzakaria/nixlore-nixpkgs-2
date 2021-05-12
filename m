From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img2pdf: 0.4.0 -> 0.4.1
Date: Wed, 12 May 2021 03:49:27 +0000
Message-ID: <122669.c839411135@nixpkgs.nixlore.dev>
In-Reply-To: <122669@nixpkgs.nixlore.dev>
References: <122669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122669#issuecomment-839411135
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122669` at f8e6c338 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- img2pdf (python38Packages.img2pdf)
- ocrmypdf
- pdfarranger
- python39Packages.img2pdf

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/img2pdf/default.nix:22:0:
```
   |
22 |     description = "Convert images to PDF via direct JPEG inclusion";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/img2pdf/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 122669` at f8e6c338 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- img2pdf (python38Packages.img2pdf)
- ocrmypdf
- pdfarranger
- python39Packages.img2pdf

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/img2pdf/default.nix:22:0:
```
   |
22 |     description = "Convert images to PDF via direct JPEG inclusion";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/img2pdf/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl2;
   |     ^
```
