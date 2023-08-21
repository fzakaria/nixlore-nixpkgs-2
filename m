From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failed to create symbolic link '/nix/store/2qywk18bv432ca2znk21964hbm1xkl41-user-units/xdg-desktop-portal-hyprland.service': File exists
Date: Mon, 21 Aug 2023 20:55:02 +0000
Message-ID: <249645.c1687030314@nixpkgs.nixlore.dev>
In-Reply-To: <249645@nixpkgs.nixlore.dev>
References: <249645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249645#issuecomment-1687030314
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned before in this thread you don't need to add the desktop portal manually. It is in the hyprland nixos-module which makes hyperland work as intended with almost no extra lines. If you have trouble configuring hyprland on NixOS I can recommend you look at fufexan's repo featured at the hyprland wiki or even mine. They are both very complete configurations providing the functionality of a full-fledged desktop environment.

A great way to inspect peoples configuration is to use the nix repl and see how the actual result looks like.

The documentation for this is pretty clear and I believe there is not really an issue to fix here.
