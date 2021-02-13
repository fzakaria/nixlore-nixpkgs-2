From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.asyncwhois: 0.2.3 -> 0.2.4
Date: Sat, 13 Feb 2021 18:28:16 +0000
Message-ID: <113023.c778658616@nixpkgs.nixlore.dev>
In-Reply-To: <113023@nixpkgs.nixlore.dev>
References: <113023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113023#issuecomment-778658616
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113023` at 98026997 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.asyncwhois <https://gist.github.com/bc79e798cf6b1388f8b5fdd4df15d500>
- python38Packages.asyncwhois <https://gist.github.com/29370399852d5d547b232a1dcb32186b>
- python39Packages.asyncwhois <https://gist.github.com/ab99b37254b366125115c60a6731f30e>

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/asyncwhois/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
