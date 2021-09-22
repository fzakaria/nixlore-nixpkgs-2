From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 14.2.0 -> 14.3.0
Date: Wed, 22 Sep 2021 09:10:29 +0000
Message-ID: <138919.c924735309@nixpkgs.nixlore.dev>
In-Reply-To: <138919@nixpkgs.nixlore.dev>
References: <138919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138919#issuecomment-924735309
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138919` at 57331741 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitlab-runner

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/continuous-integration/gitlab-runner/default.nix:35:15:
```
   |
35 |   patches = [ ./fix-shell-path.patch ];
   |               ^
```
