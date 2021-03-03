From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Wed, 03 Mar 2021 02:26:28 +0000
Message-ID: <114881.rc586058794@nixpkgs.nixlore.dev>
In-Reply-To: <114881.patch.4142ae19e834@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.patch.4142ae19e834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r586058794
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/palp/default.nix b/pkgs/applications/science/math/palp/default.nix
> @@ -9,11 +9,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "palp";
> -  version = "2.11";
> +  version = "2.20";
>  
>    src = fetchurl {
>      url = "http://hep.itp.tuwien.ac.at/~kreuzer/CY/palp/palp-${version}.tar.gz";

```suggestion
    url = "http://hep.itp.tuwien.ac.at/~kreuzer/CY/palp/${pname}-${version}.tar.gz";
```
(just for consistency; not mandatory)
