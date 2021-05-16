From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamqpcpp: 4.3.11 -> 4.3.12
Date: Sun, 16 May 2021 06:48:42 +0000
Message-ID: <123202.c841777408@nixpkgs.nixlore.dev>
In-Reply-To: <123202@nixpkgs.nixlore.dev>
References: <123202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123202#issuecomment-841777408
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123202` at 0ec1a136 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libamqpcpp

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libamqpcpp/default.nix:16:15:
```
   |
16 |   patches = [ ./libamqpcpp-darwin.patch ];
   |               ^
```
