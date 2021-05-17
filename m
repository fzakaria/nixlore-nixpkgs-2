From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-language-server: disable test timeouts
Date: Mon, 17 May 2021 23:44:57 +0000
Message-ID: <123418.c842715771@nixpkgs.nixlore.dev>
In-Reply-To: <123418@nixpkgs.nixlore.dev>
References: <123418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123418#issuecomment-842715771
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123418` at 935f8278 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cmake-language-server

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/cmake-language-server/default.nix:20:5:
```
   |
20 |     ./disable-test-timeouts.patch
   |     ^
```
