From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymata-express: 1.19 -> 1.20
Date: Mon, 31 May 2021 09:30:09 +0000
Message-ID: <125046.c851357706@nixpkgs.nixlore.dev>
In-Reply-To: <125046@nixpkgs.nixlore.dev>
References: <125046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125046#issuecomment-851357706
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125046` at 6733b900 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.pymata-express
- python39Packages.pymata-express

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pymata-express/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```
