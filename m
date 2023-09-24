From: "SrEstegosaurio" <SrEstegosaurio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Sun, 24 Sep 2023 17:22:34 +0000
Message-ID: <238101.c1732624536@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1732624536
X-GitHub-Login: SrEstegosaurio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, after running `steam --reset` I've managed to pass the _"loading user data"_ screen on Hyprland, using `xdg-desktop-portal-hyprland` and `xdg-desktop-portal-gtk`.

I'm running latest unstable, using the official hyprland flake and most wayland related derivations are being pulled from `nixpkgs-wayland`.

But when finished loading Steam appeared as an unresponsive transparent window.
