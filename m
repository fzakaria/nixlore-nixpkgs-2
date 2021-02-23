From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maelstrom: init at 3.0.7
Date: Tue, 23 Feb 2021 22:52:05 +0000
Message-ID: <114179.c784570310@nixpkgs.nixlore.dev>
In-Reply-To: <114179@nixpkgs.nixlore.dev>
References: <114179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114179#issuecomment-784570310
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114179` at eb62f66a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- maelstrom <https://gist.github.com/a9d943ebef472b9b98a87d2542934dbb>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/maelstrom/default.nix:12:15:
```
   |
12 |   patches = [ ./fix-compilation.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/maelstrom/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 114179` at eb62f66a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- maelstrom <https://gist.github.com/b00737196f8b5955eea38e60c30f66eb>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/maelstrom/default.nix:12:15:
```
   |
12 |   patches = [ ./fix-compilation.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/maelstrom/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
