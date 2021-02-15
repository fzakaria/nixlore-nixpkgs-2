From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-session: Fix 2 minute shutdown delay
Date: Mon, 15 Feb 2021 02:56:45 +0000
Message-ID: <113171.c778906743@nixpkgs.nixlore.dev>
In-Reply-To: <113171@nixpkgs.nixlore.dev>
References: <113171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113171#issuecomment-778906743
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113171` at 41e20e62 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- gnome3.gnome-session <https://gist.github.com/43acba2bc19d2bbfc4a1e35de8a5d9bc> (gnome3.gnome_session)
- pantheon.elementary-session-settings <https://gist.github.com/539af6d477d363405ea56aa6de48e59a>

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
