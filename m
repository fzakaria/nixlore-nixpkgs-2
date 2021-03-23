From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.mautrix: 0.8.16 -> 0.8.17
Date: Tue, 23 Mar 2021 21:24:58 +0000
Message-ID: <117404.c805272775@nixpkgs.nixlore.dev>
In-Reply-To: <117404@nixpkgs.nixlore.dev>
References: <117404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117404#issuecomment-805272775
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117404` at 1baab72e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mautrix-telegram
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/mautrix/default.nix:2:46:
```
  |
2 | , sqlalchemy, ruamel_yaml, CommonMark, lxml, fetchpatch
  |                                              ^
```
--------

Result of `nixpkgs-review pr 117404` at 1baab72e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mautrix-telegram
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/mautrix/default.nix:2:46:
```
  |
2 | , sqlalchemy, ruamel_yaml, CommonMark, lxml, fetchpatch
  |                                              ^
```
