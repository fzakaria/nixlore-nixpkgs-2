From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] traefik: add patch for CVE-2021-27375
Date: Thu, 25 Mar 2021 00:07:23 +0000
Message-ID: <117536.c806262341@nixpkgs.nixlore.dev>
In-Reply-To: <117536@nixpkgs.nixlore.dev>
References: <117536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117536#issuecomment-806262341
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117536` at 3e38babb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- traefik

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/traefik/default.nix:17:5:
```
   |
17 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 117536` at 3e38babb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- traefik

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/traefik/default.nix:17:5:
```
   |
17 |     (fetchpatch {
   |     ^
```
