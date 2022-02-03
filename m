From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: correct java options
Date: Thu, 03 Feb 2022 12:41:28 +0000
Message-ID: <157978.rc798523754@nixpkgs.nixlore.dev>
In-Reply-To: <157978.patch.fdb1fdb395a0@nixpkgs.nixlore.dev>
References: <157978@nixpkgs.nixlore.dev> <157978.patch.fdb1fdb395a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157978#discussion_r798523754
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -153,7 +153,7 @@ in {
>          type = types.separatedString " ";
>          default = "-Xmx2048M -Xms2048M";
>          # Example options from https://minecraft.gamepedia.com/Tutorials/Server_startup_script
> -        example = "-Xmx2048M -Xms4092M -XX:+UseG1GC -XX:+CMSIncrementalPacing "
> +        example = "-Xmx4092M -Xms4092M -XX:+UseG1GC -XX:+CMSIncrementalPacing "

Maybe switch the options around? I think initial first and then max makes more sense
