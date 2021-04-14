From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.5.9 -> 3.5.10
Date: Wed, 14 Apr 2021 08:47:43 +0000
Message-ID: <119397.c819348565@nixpkgs.nixlore.dev>
In-Reply-To: <119397@nixpkgs.nixlore.dev>
References: <119397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119397#issuecomment-819348565
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119397` at e495cfac run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mailman
- postfix
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.mailman
- python39Packages.mailman-hyperkitty

--------

Result of `nixpkgs-review pr 119397` at e495cfac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mailman
- postfix
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.mailman
- python39Packages.mailman-hyperkitty

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/postfix/default.nix:47:5:
```
   |
47 |     ./postfix-script-shell.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/postfix/default.nix:50:5:
```
   |
50 |     ./relative-symlinks.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/postfix/default.nix:48:5:
```
   |
48 |     ./postfix-3.0-no-warnings.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/postfix/default.nix:49:5:
```
   |
49 |     ./post-install-script.patch
   |     ^
```
