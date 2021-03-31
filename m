From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Wed, 31 Mar 2021 23:47:15 +0000
Message-ID: <118185.rc605289878@nixpkgs.nixlore.dev>
In-Reply-To: <118185.patch.caf6e184f978@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev> <118185.patch.caf6e184f978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#discussion_r605289878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/num-utils/default.nix b/pkgs/tools/text/num-utils/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchurl, perl }:
> +stdenv.mkDerivation rec {
> +  pname = "num-utils";
> +  version = "0.5";
> +
> +  src = fetchurl {
> +    url = "http://suso.suso.org/programs/num-utils/downloads/num-utils-${version}.tar.gz";

```suggestion
    url = "https://suso.suso.org/programs/num-utils/downloads/num-utils-${version}.tar.gz";
```
