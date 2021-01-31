From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 6.7 -> 6.8.1
Date: Sun, 31 Jan 2021 10:19:10 +0000
Message-ID: <111311.rc567403136@nixpkgs.nixlore.dev>
In-Reply-To: <111311.rc567262407@nixpkgs.nixlore.dev>
References: <111311@nixpkgs.nixlore.dev> <111311.rc567262407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111311#discussion_r567403136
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

@petabyteboy I never saw a hash change happen on other gradle packages, but I agree that it could be more likely here. And we get notified anyway...
