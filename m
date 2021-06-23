From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] games: /s/name/pname&version/
Date: Wed, 23 Jun 2021 11:00:40 +0000
Message-ID: <127823.rc656986432@nixpkgs.nixlore.dev>
In-Reply-To: <127823.patch.ce3b463c7900@nixpkgs.nixlore.dev>
References: <127823@nixpkgs.nixlore.dev> <127823.patch.ce3b463c7900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127823#discussion_r656986432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rimshot/default.nix b/pkgs/games/rimshot/default.nix
> @@ -1,9 +1,14 @@
> [...]
>  
> -let
> +stdenv.mkDerivation rec {
>    pname = "rimshot";
>    version = "1.0";
>  
> +  src = fetchurl {
> +    url = "http://stabyourself.net/dl.php?file=${pname}/${pname}-source.zip";

```suggestion
    url = "https://stabyourself.net/dl.php?file=${pname}/${pname}-source.zip";
```
