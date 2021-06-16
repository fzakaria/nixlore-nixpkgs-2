From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:02:00 +0000
Message-ID: <127003.rc652833767@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652833767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amrnb/default.nix b/pkgs/development/libraries/amrnb/default.nix
> @@ -1,7 +1,8 @@
>  {lib, stdenv, fetchurl, unzip}:
>  
>  stdenv.mkDerivation {
> -  name = "amrnb-11.0.0.0";
> +  pname = "amrnb";
> +  version = "11.0.0.0";
>    srcAmr = fetchurl {
>      url = "http://www.3gpp.org/ftp/Specs/latest/Rel-11/26_series/26104-b00.zip";

```suggestion
    url = "https://www.3gpp.org/ftp/Specs/latest/Rel-11/26_series/26104-b00.zip";
```
