From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: 21.01.14.108 -> 21.06.14.110
Date: Wed, 04 Aug 2021 16:59:34 +0000
Message-ID: <132679.c892819956@nixpkgs.nixlore.dev>
In-Reply-To: <132679@nixpkgs.nixlore.dev>
References: <132679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132679#issuecomment-892819956
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132679` at 56bbefa1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- roswell

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/roswell/default.nix:15:5:
```
   |
15 |     ./0001-get-image-from-environment.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 132679` at b0f5171d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- roswell
