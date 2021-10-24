From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 4.5 -> 4.7
Date: Sun, 24 Oct 2021 23:29:23 +0000
Message-ID: <142788.rc735186807@nixpkgs.nixlore.dev>
In-Reply-To: <142788.patch.0a0795ee9ed9@nixpkgs.nixlore.dev>
References: <142788@nixpkgs.nixlore.dev> <142788.patch.0a0795ee9ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142788#discussion_r735186807
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
> @@ -9,13 +9,13 @@ let
> [...]
> +  version = "4.7";
>  
>    src = fetchFromGitHub {
>      owner = "spaam";
>      repo = "svtplay-dl";
>      rev = version;
> -    sha256 = "sha256-TiJWy5WU1VsseodfgfemAsUc5/hDwSlM03ITRYTvJbg=";
> +    sha256 = "19ajm4bf7knnchggfbajx0c29q4sj8ffsvqmgizgsjdz48ppx2yf";

Use SRI format.
```suggestion
    sha256 = "sha256-zot+LyK/Sf1+fBVv7RySmuAkGOhSLfceZNbO4xapUqU=";
```
