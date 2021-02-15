From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-session: Fix 2 minute shutdown delay
Date: Mon, 15 Feb 2021 02:56:44 +0000
Message-ID: <113171.c778906739@nixpkgs.nixlore.dev>
In-Reply-To: <113171@nixpkgs.nixlore.dev>
References: <113171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113171#issuecomment-778906739
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113171` at 41e20e62 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- gnome3.gnome-session <https://gist.github.com/bceef161d03125de7aa27ccc41505878> (gnome3.gnome_session)
- pantheon.elementary-session-settings <https://gist.github.com/791c1d4876961d5746d90aa1aedcd639>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/gnome-session/default.nix:18:5:
```
   |
18 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/gnome-session/default.nix:25:5:
```
   |
25 |     (fetchpatch {
   |     ^
```
