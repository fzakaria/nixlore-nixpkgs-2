From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 16:11:55 +0000
Message-ID: <97256.rc484087689@nixpkgs.nixlore.dev>
In-Reply-To: <97256@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484087689
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-gsettings-schemas/default.nix b/pkgs/desktops/cinnamon/cinnamon-gsettings-schemas/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv

preferably, you should name this `cinnamon-gsettings-overrides`. The name of the package in pantheon isn't correct and confusing.
