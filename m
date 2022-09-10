From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sickgear: 0.25.35 -> 0.25.40, patch & optional dependencies
Date: Sat, 10 Sep 2022 18:23:59 +0000
Message-ID: <187983.rc967687129@nixpkgs.nixlore.dev>
In-Reply-To: <187983.patch.d294d2a6fd46@nixpkgs.nixlore.dev>
References: <187983@nixpkgs.nixlore.dev> <187983.patch.d294d2a6fd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187983#discussion_r967687129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sickbeard/sickgear.nix b/pkgs/servers/sickbeard/sickgear.nix
> @@ -1,23 +1,27 @@
> [...]
>    dontBuild = true;
>    doCheck = false;
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ pythonEnv ];
> +  buildInputs = [ pythonEnv libarchive ];
> +
> +  patches = [

patches are usually put right after src.
