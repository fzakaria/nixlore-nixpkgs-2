From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: 0.8.0 -> 0.9.0
Date: Mon, 19 Apr 2021 09:49:32 +0000
Message-ID: <119853.c822335218@nixpkgs.nixlore.dev>
In-Reply-To: <119853@nixpkgs.nixlore.dev>
References: <119853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119853#issuecomment-822335218
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119853` at 266deaa9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aioimaplib
- python39Packages.aioimaplib

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/aioimaplib/default.nix:11:3:
```
   |
11 | , pythonAtLeast
   |   ^
```
--------

Result of `nixpkgs-review pr 119853` at da64c39d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aioimaplib
- python39Packages.aioimaplib
