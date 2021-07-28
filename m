From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcprime: fix application dirs
Date: Wed, 28 Jul 2021 11:27:11 +0000
Message-ID: <131748.c888234067@nixpkgs.nixlore.dev>
In-Reply-To: <131748@nixpkgs.nixlore.dev>
References: <131748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131748#issuecomment-888234067
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131748` at e1727892 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- coreaction
- corearchiver
- coregarage
- corehunt
- coreimage
- coreterminal
- libcprime

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libcprime/default.nix:22:15:
```
   |
22 |   patches = [ ./0001-fix-application-dirs.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 131748` at 7b299ee7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- coreaction
- corearchiver
- corefm
- coregarage
- corehunt
- coreimage
- coreshot
- coreterminal
- coretoppings
- libcprime
