From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build
Date: Sun, 23 May 2021 18:10:05 +0000
Message-ID: <124175.c846602801@nixpkgs.nixlore.dev>
In-Reply-To: <124175@nixpkgs.nixlore.dev>
References: <124175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124175#issuecomment-846602801
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124175` at e3f05415 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- diffoscopeMinimal

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/diffoscope/default.nix:29:5:
```
   |
29 |     ./ignore_links.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 124175` at e3f05415 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- diffoscope
- diffoscopeMinimal

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/diffoscope/default.nix:29:5:
```
   |
29 |     ./ignore_links.patch
   |     ^
```
