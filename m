From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.isbnlib: 3.10.6 -> 3.10.7
Date: Mon, 12 Apr 2021 14:27:02 +0000
Message-ID: <119221.c817858833@nixpkgs.nixlore.dev>
In-Reply-To: <119221@nixpkgs.nixlore.dev>
References: <119221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119221#issuecomment-817858833
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119221` at 29e9863e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- papis (python38Packages.papis)
- python38Packages.isbnlib
- python39Packages.isbnlib
- python39Packages.papis

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/isbnlib/default.nix:30:5:
```
   |
30 |     license = licenses.lgpl3;
   |     ^
```
