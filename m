From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 00:01:17 +0000
Message-ID: <128037.c868083431@nixpkgs.nixlore.dev>
In-Reply-To: <128037@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#issuecomment-868083431
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128037` at 06a3797b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- inkscape-extensions.applytransforms
- inkscape-extensions.hexmap

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/graphics/inkscape/extensions.nix:12:5:
```
   |
12 |     name = "hexmap";
   |     ^
```
Near pkgs/applications/graphics/inkscape/extensions.nix:13:5:
```
   |
13 |     version = "2020-06-06";
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix:7:3:
```
  |
7 |   name = "inkscape-applytransforms";
  |   ^
```
Near pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix:8:3:
```
  |
8 |   version = "0.0.0+unstable=2021-05-11";
  |   ^
```
--------

Result of `nixpkgs-review pr 128037` at 5efd65b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  52 packages skipped due to time constraints:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- btrbk
- capitaine-cursors
- ...

  2 packages built successfully:

- inkscape
- inkscape-with-extensions

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/inkex/default.nix:34:0:
```
   |
34 |     description = "Inkscape Extensions Library";
   | ^
```
