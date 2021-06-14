From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.6.0 -> 3.6.1
Date: Mon, 14 Jun 2021 14:35:22 +0000
Message-ID: <126834.c860735529@nixpkgs.nixlore.dev>
In-Reply-To: <126834@nixpkgs.nixlore.dev>
References: <126834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126834#issuecomment-860735529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126834` at b57edd47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mailman
- postfix
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.mailman
- python39Packages.mailman-hyperkitty

--------

Result of `nixpkgs-review pr 126834` at b57edd47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mailman
- postfix
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.mailman
- python39Packages.mailman-hyperkitty

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mail/postfix/default.nix:50:5:
```
   |
50 |     ./relative-symlinks.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mail/postfix/default.nix:49:5:
```
   |
49 |     ./post-install-script.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mail/postfix/default.nix:47:5:
```
   |
47 |     ./postfix-script-shell.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mail/postfix/default.nix:48:5:
```
   |
48 |     ./postfix-3.0-no-warnings.patch
   |     ^
```
