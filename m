From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 13.11.0 -> 13.12.0
Date: Fri, 21 May 2021 07:14:13 +0000
Message-ID: <123871.c845718186@nixpkgs.nixlore.dev>
In-Reply-To: <123871@nixpkgs.nixlore.dev>
References: <123871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123871#issuecomment-845718186
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123871` at 5ed9be27 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitlab-runner

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/continuous-integration/gitlab-runner/default.nix:36:15:
```
   |
36 |   patches = [ ./fix-shell-path.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 123871` at 5ed9be27 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitlab-runner

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/continuous-integration/gitlab-runner/default.nix:36:15:
```
   |
36 |   patches = [ ./fix-shell-path.patch ];
   |               ^
```
