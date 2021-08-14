From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catgirl: fix compiler warning, remove unneeded buildInput
Date: Sat, 14 Aug 2021 22:04:45 +0000
Message-ID: <133942.c898963770@nixpkgs.nixlore.dev>
In-Reply-To: <133942@nixpkgs.nixlore.dev>
References: <133942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133942#issuecomment-898963770
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133942` at 9ad15b39 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- catgirl

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/irc/catgirl/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 133942` at 9ad15b39 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- catgirl
