From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 6.7 -> 6.8.1
Date: Sat, 30 Jan 2021 16:08:08 +0000
Message-ID: <111311.rc567265316@nixpkgs.nixlore.dev>
In-Reply-To: <111311.rc567262407@nixpkgs.nixlore.dev>
References: <111311@nixpkgs.nixlore.dev> <111311.rc567262407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111311#discussion_r567265316
X-GitHub-Login: lorenzleutgeb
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

If I can be of help here, please just tell me, otherwise I'll relax until you know exactly what you want to do :)
