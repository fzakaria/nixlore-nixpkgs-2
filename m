From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gdm: use white nixos logo
Date: Thu, 25 Feb 2021 19:34:13 +0000
Message-ID: <114387.c786149413@nixpkgs.nixlore.dev>
In-Reply-To: <114387@nixpkgs.nixlore.dev>
References: <114387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114387#issuecomment-786149413
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114387` at 3e0296b3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- xmonad_log_applet

  15 packages built:

- adapta-gtk-theme <https://gist.github.com/c2325fdaba074be59f0a35a7a6282187>
- chrome-gnome-shell <https://gist.github.com/a0e289ea186e2e0a1785b5b064a5da09>
- gnome3.gdm <https://gist.github.com/711929baa20e16ade621ae8992724ce8>
- gnome3.gnome-applets <https://gist.github.com/6be3aab5b975fcee063d7cc003f2eb5f>
- gnome3.gnome-flashback <https://gist.github.com/d2b37719ec17e04e72d5b5559d7a759b>
- gnome3.gnome-initial-setup <https://gist.github.com/f2fec28486811e8aa7d219b01bb35de9>
- gnome3.gnome-panel <https://gist.github.com/12e318f28a2b6cdaaea26063c0ae38b1>
- gnome3.gnome-session <https://gist.github.com/a9e8cc54d8cc25e6284485212d3d4686> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/3cbc3d768ec549788b26b2f18dfa7046> (gnome3.gnome_shell)
- gnome3.gnome-terminal <https://gist.github.com/e114cdba7b26119a71a7824fd8f79e8c> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/0a632b1f635f78cad4eba76e052c5e7b> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/ee04b7295a4f1e0420b140f0dadf00d9>
- gnomeExtensions.easyScreenCast <https://gist.github.com/09e1e04f5e75ad41f9b778947849b635>
- gnomeExtensions.gsconnect <https://gist.github.com/e8abdfd3f16e36b6b5931b9e18ecade2>
- pantheon.elementary-session-settings <https://gist.github.com/8854869ee18690d19e67f9357b8f89cd>

  2 suggestions:

- warning: unused-argument

Unused argument: `librsvg`.
Near pkgs/desktops/gnome-3/core/gdm/default.nix:27:3:
```
   |
27 | , librsvg
   |   ^
```
- warning: unused-argument

Unused argument: `libxml2`.
Near pkgs/desktops/gnome-3/core/gdm/default.nix:12:3:
```
   |
12 | , libxml2
   |   ^
```
--------

Result of `nixpkgs-review pr 114387` at 3e0296b3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- xmonad_log_applet

  16 packages built:

- adapta-gtk-theme <https://gist.github.com/84019bf42fcf985fd8a23bf34f5a2953>
- chrome-gnome-shell <https://gist.github.com/d52e523ace89b268aa4aeb447b31c4ba>
- gnome3.gdm <https://gist.github.com/fa2d93e5af6a53cdad1646810263bcda>
- gnome3.gnome-applets <https://gist.github.com/0e605dd02927ab289ee3d24da82573cd>
- gnome3.gnome-flashback <https://gist.github.com/e11a8c181662728ec9ecdea60b9c88d6>
- gnome3.gnome-initial-setup <https://gist.github.com/07b8b0dbc39edf11d43f97a8e9d5db74>
- gnome3.gnome-panel <https://gist.github.com/a676926567a5413c5083ea6b8934384f>
- gnome3.gnome-session <https://gist.github.com/f5e533b179a86fbdb8607c835ad20458> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/ed944f90bff3f86905673de9a2ed88a7> (gnome3.gnome_shell)
- gnome3.gnome-terminal <https://gist.github.com/6e34f06593c86ce941c28bb01f93b870> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/5405cf8adf6e4291c77b94e85a729952> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/5fa1da001a279a15522f614ad6f32af0>
- gnomeExtensions.easyScreenCast <https://gist.github.com/9c35fdf0f99c3b7721cc2df655a24b65>
- gnomeExtensions.gsconnect <https://gist.github.com/fe7e93b798cbad1b1c1395dad5ff80b2>
- gnomeExtensions.night-theme-switcher <https://gist.github.com/8f170f288024c0009c1b2ac7f4fbb418>
- pantheon.elementary-session-settings <https://gist.github.com/5db227790a38dba81bdaf6109433ab47>

  2 suggestions:

- warning: unused-argument

Unused argument: `librsvg`.
Near pkgs/desktops/gnome-3/core/gdm/default.nix:27:3:
```
   |
27 | , librsvg
   |   ^
```
- warning: unused-argument

Unused argument: `libxml2`.
Near pkgs/desktops/gnome-3/core/gdm/default.nix:12:3:
```
   |
12 | , libxml2
   |   ^
```
