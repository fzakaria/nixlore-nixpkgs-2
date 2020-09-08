From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cinnamon: add warpinator & blueberry pkgs
Date: Tue, 08 Sep 2020 14:47:44 +0000
Message-ID: <97454.rc484979473@nixpkgs.nixlore.dev>
In-Reply-To: <97454.patch.8c4dd13e3fea@nixpkgs.nixlore.dev>
References: <97454@nixpkgs.nixlore.dev> <97454.patch.8c4dd13e3fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97454#discussion_r484979473
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
> @@ -12,6 +12,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>      installPhase = "mv svg $out/share/iso-flags-svg";
>    });
>  
> +  blueberry = pkgs.blueberry; # copy blueberry to our scope

you could `inherit (pkgs) blueberry` but I really don't think it's necessary?
