From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/plasma5: Install default KDE apps for music, images and documents
Date: Mon, 26 Oct 2020 02:48:22 +0000
Message-ID: <101725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101725
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I received this commit via Email and think this might require discussion with
those maintaining the KDE Plasma modules & packages.

> >From https://apps.kde.org/:
> Elisa is a simple KDE music player (with builtin internet radio support),
> Okular is a universal KDE document viewer (can fill PDF forms),
> Gwenview is a fast and easy to use KDE image viewer.
>
> All three are missing in the default installation KDE installation, e.g.
>
> 	services.xserver = {
> 	  displayManager.sddm.enable = true;
> 	  desktopManager.plasma5.enable = true;
> 	};
>
> which provides no alternatives, hence requiring them whilst being
> offline is unfortunate, so install them by default.

###### Things done

-  [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [X] I did execute nixos/tests/plasma5.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101725
base-commit: 3216b8571373b368a0ce809e2976fad8bffd0b90
