From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nufraw: fix build
Date: Thu, 03 Jun 2021 13:35:26 +0000
Message-ID: <125486.c853874100@nixpkgs.nixlore.dev>
In-Reply-To: <125486@nixpkgs.nixlore.dev>
References: <125486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125486#issuecomment-853874100
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125486` at 38878b2d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nufraw
- nufraw-thumbnailer

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/graphics/nufraw/default.nix:57:15:
```
   |
57 |   patches = [ ./move-extern-c.patch ];
   |               ^
```
