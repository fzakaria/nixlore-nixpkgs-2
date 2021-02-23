From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 13.8.0 -> 13.9.0
Date: Tue, 23 Feb 2021 09:16:15 +0000
Message-ID: <114087.c784026130@nixpkgs.nixlore.dev>
In-Reply-To: <114087@nixpkgs.nixlore.dev>
References: <114087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114087#issuecomment-784026130
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114087` at 44863a15 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gitlab-runner <https://gist.github.com/a1233c6153612051d7fcf04f104a15d0>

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

Result of `nixpkgs-review pr 114087` at 44863a15 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gitlab-runner <https://gist.github.com/fa84ec6997a8503f5fd19b55bb13007b>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/continuous-integration/gitlab-runner/default.nix:36:15:
```
   |
36 |   patches = [ ./fix-shell-path.patch ];
   |               ^
```
