From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fn-cli: init at 0.6.6
Date: Wed, 26 May 2021 02:52:14 +0000
Message-ID: <124447.c848415381@nixpkgs.nixlore.dev>
In-Reply-To: <124447@nixpkgs.nixlore.dev>
References: <124447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124447#issuecomment-848415381
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124447` at 21bad170 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fn-cli

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/networking/cluster/fn-cli/default.nix:11:16:
```
   |
11 |     homepage = https://fnproject.io;
   |                ^
```
--------

Result of `nixpkgs-review pr 124447` at 75b6843d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fn-cli
