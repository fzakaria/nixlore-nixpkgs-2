From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: 0.58.0 -> 0.60.0
Date: Wed, 03 Mar 2021 21:17:26 +0000
Message-ID: <115013.c790061009@nixpkgs.nixlore.dev>
In-Reply-To: <115013@nixpkgs.nixlore.dev>
References: <115013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115013#issuecomment-790061009
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115013` at 03461272 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libdnf <https://gist.github.com/f844beaff301b34c4ee945cfdfba9590>
- microdnf <https://gist.github.com/1aa0dd8b39d978d0e91e559e49ce3a27>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/libdnf/default.nix:15:45:
```
   |
15 |   patches = lib.optionals stdenv.isDarwin [ ./darwin.patch ];
   |                                             ^
```
