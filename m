From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brackets: drop
Date: Sun, 24 Jan 2021 19:28:19 +0000
Message-ID: <110709.rc563337984@nixpkgs.nixlore.dev>
In-Reply-To: <110709.patch.89cb93aefed7@nixpkgs.nixlore.dev>
References: <110709@nixpkgs.nixlore.dev> <110709.patch.89cb93aefed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110709#discussion_r563337984
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -70,6 +70,7 @@ mapAliases ({
>    bazaarTools = throw "bazaar has been deprecated by breezy."; # added 2020-04-19
>    beegfs = throw "beegfs has been removed."; # added 2019-11-24
>    bluezFull = bluez; # Added 2019-12-03
> +  brackets = throw "brackets has been removed, it was unmaintained and had open vulnerabilities";

can u add a date on this line?
