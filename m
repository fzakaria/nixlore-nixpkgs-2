From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 3.0.6 -> 3.1.3, python3Packages.thinc: 8.0.3 -> 8.0.10
Date: Thu, 23 Sep 2021 12:22:07 +0000
Message-ID: <139142.c925759465@nixpkgs.nixlore.dev>
In-Reply-To: <139142@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142#issuecomment-925759465
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139142` at c4fadf88 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- python39Packages.thinc

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/spacy-transformers/default.nix:43:5:
```
   |
43 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/spacy/default.nix:87:5:
```
   |
87 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unused-argument

Unused argument: `pathlib`.
Near pkgs/development/python-modules/thinc/default.nix:16:3:
```
   |
16 | , pathlib
   |   ^
```
