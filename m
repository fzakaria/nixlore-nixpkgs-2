From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.16.3 -> 2.16.9
Date: Sat, 30 Jan 2021 17:57:06 +0000
Message-ID: <111307.rc567282407@nixpkgs.nixlore.dev>
In-Reply-To: <111307.patch.54be5b6963e5@nixpkgs.nixlore.dev>
References: <111307@nixpkgs.nixlore.dev> <111307.patch.54be5b6963e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111307#discussion_r567282407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
> @@ -11,14 +11,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mbedtls";
> -  name = "mbedtls-${version}";
> -  version = "2.16.3"; # nixpkgs-update: no auto update
> +  version = "2.16.9"; # nixpkgs-update: no auto update

```suggestion
  version = "2.16.9";
```
