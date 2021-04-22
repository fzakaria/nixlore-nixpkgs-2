From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 5.2.0 -> 5.2.1
Date: Thu, 22 Apr 2021 06:44:57 +0000
Message-ID: <120146.c824584483@nixpkgs.nixlore.dev>
In-Reply-To: <120146@nixpkgs.nixlore.dev>
References: <120146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120146#issuecomment-824584483
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120146` at d653a01b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.r2pipe
- python39Packages.r2pipe
- radare2

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/analysis/radare2/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 120146` at 81b1905c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.r2pipe
- python39Packages.r2pipe
- radare2
