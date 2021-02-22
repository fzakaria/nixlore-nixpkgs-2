From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abiword: patch FHS path in configure
Date: Mon, 22 Feb 2021 14:15:38 +0000
Message-ID: <114003.c783405466@nixpkgs.nixlore.dev>
In-Reply-To: <114003@nixpkgs.nixlore.dev>
References: <114003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114003#issuecomment-783405466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114003` at 319f048f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- abiword <https://gist.github.com/c749066170153eb8b605188bb1b8e1e2>
- wv <https://gist.github.com/2eafbcb5234ea8268b5c824e21c9b4ec>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/wv/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/wv/default.nix:26:5:
```
   |
26 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/abiword/default.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114003` at 319f048f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- abiword <https://gist.github.com/1e0e6a37fd525d26f6780f1a4a6237f2>
- wv <https://gist.github.com/6aa9534fdf864fc8fa25f30784526f96>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/wv/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/wv/default.nix:26:5:
```
   |
26 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/abiword/default.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
