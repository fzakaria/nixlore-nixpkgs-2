From: "makusu720" <makusu720@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failed to create symbolic link '/nix/store/2qywk18bv432ca2znk21964hbm1xkl41-user-units/xdg-desktop-portal-hyprland.service': File exists
Date: Thu, 17 Aug 2023 12:47:08 +0000
Message-ID: <249645.c1682226013@nixpkgs.nixlore.dev>
In-Reply-To: <249645@nixpkgs.nixlore.dev>
References: <249645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249645#issuecomment-1682226013
X-GitHub-Login: makusu720
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been a recent change, you no longer need to pass the `xdg-desktop-portal-hyprland` package to extraPortals. The Hyprland package does it automatically: `programs.hyprland.portalPackage` has `pkgs.xdg-desktop-portal-hyprland` set by default.
