From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 09:06:46 +0000
Message-ID: <125180.c851962659@nixpkgs.nixlore.dev>
In-Reply-To: <125180@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#issuecomment-851962659
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125180` at f3a58384 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- gnome.gnome-applets
- gnome.gnome-flashback
- gnome.gnome-panel
- xmonad_log_applet

  1 package built successfully:

- nixos-install-tools

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnome/misc/gnome-panel/default.nix:35:15:
```
   |
35 |   patches = [ ./modulesdir-env-var.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `wmCommand`.
Near pkgs/desktops/gnome/misc/gnome-flashback/default.nix:191:49:
```
    |
191 |       mkSystemdTargetForWm = { wmName, wmLabel, wmCommand, enableGnomePanel }:
    |                                                 ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/misc/gnome-flashback/default.nix:202:7:
```
    |
202 |       license = licenses.gpl2;
    |       ^
```
- warning: unused-argument

Unused argument: `enableGnomePanel`.
Near pkgs/desktops/gnome/misc/gnome-flashback/default.nix:191:60:
```
    |
191 |       mkSystemdTargetForWm = { wmName, wmLabel, wmCommand, enableGnomePanel }:
    |                                                            ^
```
- warning: unused-argument

Unused argument: `wmLabel`.
Near pkgs/desktops/gnome/misc/gnome-flashback/default.nix:191:40:
```
    |
191 |       mkSystemdTargetForWm = { wmName, wmLabel, wmCommand, enableGnomePanel }:
    |                                        ^
```
