From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hamlib: 3.3 -> 4.2
Date: Fri, 23 Jul 2021 16:47:41 +0000
Message-ID: <129950.rc675701332@nixpkgs.nixlore.dev>
In-Reply-To: <129950.patch.a3f4b6f890d6@nixpkgs.nixlore.dev>
References: <129950@nixpkgs.nixlore.dev> <129950.patch.a3f4b6f890d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129950#discussion_r675701332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hamlib/default.nix b/pkgs/development/libraries/hamlib/default.nix
> @@ -1,20 +1,50 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "hamlib";
>    version = "3.3";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "10788mgrhbc57zpzakcxv5aqnr2819pcshml6fbh8zvnkja562y9";
> +    sha256 =  "10788mgrhbc57zpzakcxv5aqnr2819pcshml6fbh8zvnkja562y9";

```suggestion
    sha256 = "10788mgrhbc57zpzakcxv5aqnr2819pcshml6fbh8zvnkja562y9";
```
