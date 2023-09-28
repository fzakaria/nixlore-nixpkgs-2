From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badlion-client: init at 3.15.0
Date: Thu, 28 Sep 2023 13:02:19 +0000
Message-ID: <255703.rc1340117605@nixpkgs.nixlore.dev>
In-Reply-To: <255703.patch.778f5353045c@nixpkgs.nixlore.dev>
References: <255703@nixpkgs.nixlore.dev> <255703.patch.778f5353045c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255703#discussion_r1340117605
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    '';
> +
> +    meta = with lib; {
> +      description = "The Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more.";
> +      homepage = "https://client.badlion.net";
> +      license = with licenses; [ unfree ];
> +      maintainers = with maintainers; [ ometic ];
> +      platforms = [ "x86_64-linux" ];

I'm not totally sure, but you should be able to change this to `platforms.linux`, which is probably more readable in the long run.
```suggestion
      platforms = platforms.linux;
```
