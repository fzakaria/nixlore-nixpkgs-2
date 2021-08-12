From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 1.9.9 -> 1.9.10
Date: Thu, 12 Aug 2021 00:04:33 +0000
Message-ID: <133522.c897240831@nixpkgs.nixlore.dev>
In-Reply-To: <133522@nixpkgs.nixlore.dev>
References: <133522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133522#issuecomment-897240831
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133522` at 4dfa596f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kea
- nixos-install-tools

--------

Result of `nixpkgs-review pr 133522` at 4dfa596f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kea
- nixos-install-tools

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/kea/default.nix:24:15:
```
   |
24 |   patches = [ ./dont-create-var.patch ];
   |               ^
```
