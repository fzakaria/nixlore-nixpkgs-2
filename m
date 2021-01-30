From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 6.7 -> 6.8.1
Date: Sat, 30 Jan 2021 15:40:15 +0000
Message-ID: <111311.rc567262407@nixpkgs.nixlore.dev>
In-Reply-To: <111311.patch.54bf37a9576f@nixpkgs.nixlore.dev>
References: <111311@nixpkgs.nixlore.dev> <111311.patch.54bf37a9576f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111311#discussion_r567262407
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -88,7 +88,7 @@ let
>    '';
>  
>    # The default one still uses jdk8 (#89731)
> -  gradle_6 = (gradleGen.override (old: { java = jdk; })).gradle_6_7;
> +  gradle_6 = (gradleGen.override (old: { java = jdk; })).gradle_6_8;

we can just use gradle_latest here (with the jdk override) now that 6 is the default
