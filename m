From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: Avoid segfault when running under Wayland
Date: Tue, 09 Feb 2021 13:56:47 +0000
Message-ID: <112520.c775955657@nixpkgs.nixlore.dev>
In-Reply-To: <112520@nixpkgs.nixlore.dev>
References: <112520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112520#issuecomment-775955657
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112520` at 90e59946 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- spaceFM <https://gist.github.com/4dcc63d385a6427d0998f451a576c69c>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/spacefm/default.nix:17:5:
```
   |
17 |     ./glibc-fix.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/spacefm/default.nix:18:5:
```
   |
18 |     ./x11-only.patch
   |     ^
```
