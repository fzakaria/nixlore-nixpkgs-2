From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cubeb: Add Darwin support
Date: Sun, 08 Jan 2023 23:58:47 +0000
Message-ID: <201097.rc1064223819@nixpkgs.nixlore.dev>
In-Reply-To: <201097.patch.a23af657103e@nixpkgs.nixlore.dev>
References: <201097@nixpkgs.nixlore.dev> <201097.patch.a23af657103e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201097#discussion_r1064223819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/cubeb/default.nix b/pkgs/development/libraries/audio/cubeb/default.nix
> @@ -43,14 +55,14 @@ stdenv.mkDerivation {
> [...]
>    };
>  
>    meta = with lib; {
>      description = "Cross platform audio library";
>      homepage = "https://github.com/mozilla/cubeb";
>      license = licenses.isc;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
