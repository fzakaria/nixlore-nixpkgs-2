From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: 2020.4.0 -> 2021-04-03
Date: Mon, 17 May 2021 23:03:17 +0000
Message-ID: <123416.c842697305@nixpkgs.nixlore.dev>
In-Reply-To: <123416@nixpkgs.nixlore.dev>
References: <123416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123416#issuecomment-842697305
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123416` at 6678279b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- tests.trivial
- ultrastardx

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/games/ultrastardx/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
