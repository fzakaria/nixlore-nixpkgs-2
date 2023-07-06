From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ezquake: 3.2.3 -> 3.6.2
Date: Thu, 06 Jul 2023 20:44:44 +0000
Message-ID: <226174.rc1254900089@nixpkgs.nixlore.dev>
In-Reply-To: <226174.patch.05207f4addb5@nixpkgs.nixlore.dev>
References: <226174@nixpkgs.nixlore.dev> <226174.patch.05207f4addb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226174#discussion_r1254900089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ezquake/default.nix b/pkgs/games/ezquake/default.nix
> @@ -30,7 +32,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    meta = with lib; {
> -    homepage = "http://ezquake.github.io/";
> +    homepage = "http://ezquake.com/";

```suggestion
    homepage = "https://ezquake.com/";
```
