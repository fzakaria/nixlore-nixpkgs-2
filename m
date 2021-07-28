From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkice: 1.3 -> 1.4
Date: Wed, 28 Jul 2021 22:58:34 +0000
Message-ID: <131853.c888673401@nixpkgs.nixlore.dev>
In-Reply-To: <131853@nixpkgs.nixlore.dev>
References: <131853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131853#issuecomment-888673401
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131853` at 2e7a38fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- darkice

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/audio/darkice/default.nix:27:15:
```
   |
27 |   patches = [ ./fix-undeclared-memmove.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/audio/darkice/default.nix:34:5:
```
   |
34 |     license = lib.licenses.gpl3;
   |     ^
```
