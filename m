From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-shell: 13.15.1 -> 13.17.0
Date: Thu, 08 Apr 2021 22:59:56 +0000
Message-ID: <118861.c816285062@nixpkgs.nixlore.dev>
In-Reply-To: <118861@nixpkgs.nixlore.dev>
References: <118861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118861#issuecomment-816285062
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118861` at 7377a1df run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitlab-shell

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/gitlab-shell/default.nix:15:15:
```
   |
15 |   patches = [ ./remove-hardcoded-locations.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 118861` at 7377a1df run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitlab-shell
