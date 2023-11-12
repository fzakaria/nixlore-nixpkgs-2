From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop on wayland: black screen when screen sharing
Date: Sun, 12 Nov 2023 13:52:26 +0000
Message-ID: <251371.c1807135317@nixpkgs.nixlore.dev>
In-Reply-To: <251371@nixpkgs.nixlore.dev>
References: <251371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251371#issuecomment-1807135317
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same issue under NixOs and sway (https://github.com/gabyx/dotfiles/blob/82b9b9a5a2ab8ae2cd8cc1db4218c91469b3f36f/nixos/modules/windowing.nix)

with the following enabled. Chrome with Google Meets works so far.

```nix
 xdg.portal = {
    enable = true;
    extraPortals = [pkgs.xdg-desktop-portal pkgs.xdg-desktop-portal-gtk ]
  };
```

Hopefully #267050 fixes this.
