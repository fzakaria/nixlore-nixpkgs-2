From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.3 -> 1.7.16
Date: Sat, 07 Aug 2021 16:32:41 +0000
Message-ID: <133024.c894676145@nixpkgs.nixlore.dev>
In-Reply-To: <133024@nixpkgs.nixlore.dev>
References: <133024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133024#issuecomment-894676145
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133024` at d6f65210 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- epson-escpr

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/drivers/epson-escpr/default.nix:20:15:
```
   |
20 |   patches = [ ./cups-filter-ppd-dirs.patch ];
   |               ^
```
