From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 13.10.0 -> 13.11.0
Date: Wed, 21 Apr 2021 09:38:06 +0000
Message-ID: <120039.c823926039@nixpkgs.nixlore.dev>
In-Reply-To: <120039@nixpkgs.nixlore.dev>
References: <120039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120039#issuecomment-823926039
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120039` at 9b978283 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitlab-runner

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/continuous-integration/gitlab-runner/default.nix:36:15:
```
   |
36 |   patches = [ ./fix-shell-path.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 120039` at 9b978283 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitlab-runner

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/continuous-integration/gitlab-runner/default.nix:36:15:
```
   |
36 |   patches = [ ./fix-shell-path.patch ];
   |               ^
```
