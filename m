From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use a different xdg desktop portal with hyprland
Date: Tue, 08 Aug 2023 16:36:26 +0000
Message-ID: <247952.c1669954654@nixpkgs.nixlore.dev>
In-Reply-To: <247952@nixpkgs.nixlore.dev>
References: <247952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247952#issuecomment-1669954654
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.hyprland.portalPackage` exists so that users can override `xdp-hyprland` from Nixpkgs with the one from [the flake](https://github.com/hyprwm/xdg-desktop-portal-hyprland). It's not supposed to be used to change the actual program, like replacing `xdp-hyprland` with `xdp-wlr`.

Also, using `xdp-wlr` instead would not help you either, since it only allows fullscreen sharing. Window and region sharing were added only by `xdp-hyprland`.

In any case, I'll look into the issue.
