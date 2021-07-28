From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/system: replace name with pname&version
Date: Wed, 28 Jul 2021 12:37:08 +0000
Message-ID: <131710.rc678259458@nixpkgs.nixlore.dev>
In-Reply-To: <131710.patch.e170c652440d@nixpkgs.nixlore.dev>
References: <131710@nixpkgs.nixlore.dev> <131710.patch.e170c652440d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131710#discussion_r678259458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ts/default.nix b/pkgs/tools/system/ts/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    src = fetchurl {
> -    url = "http://viric.name/~viric/soft/ts/${name}.tar.gz";
> +    url = "http://viric.name/~viric/soft/ts/ts-${version}.tar.gz";

```suggestion
    url = "https://viric.name/~viric/soft/ts/ts-${version}.tar.gz";
```
