From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripasso-cursive: 0.4.0 -> 0.5.1
Date: Sun, 20 Jun 2021 00:06:42 +0000
Message-ID: <127481.c864478665@nixpkgs.nixlore.dev>
In-Reply-To: <127481@nixpkgs.nixlore.dev>
References: <127481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127481#issuecomment-864478665
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127481` at 89f642c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ripasso-cursive

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/ripasso/cursive.nix:15:15:
```
   |
15 |   patches = [ ./fix-tests.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/ripasso/cursive.nix:37:5:
```
   |
37 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 127481` at 89f642c0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ripasso-cursive
