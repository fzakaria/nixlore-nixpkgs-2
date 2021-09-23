From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iqueue: init at 0.1.0
Date: Thu, 23 Sep 2021 02:48:48 +0000
Message-ID: <139064.rc714437163@nixpkgs.nixlore.dev>
In-Reply-To: <139064.patch.1c7f6562e20a@nixpkgs.nixlore.dev>
References: <139064@nixpkgs.nixlore.dev> <139064.patch.1c7f6562e20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139064#discussion_r714437163
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/iqueue/default.nix b/pkgs/development/libraries/iqueue/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchurl, pkg-config, libbsd, microsoft_gsl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "iqueue";
> +  version = "0.1.0";
> +  src = fetchurl {
> +    url = "https://github.com/twosigma/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256:0049fnr02k15gr21adav33swrwxrpbananilnrp63vp5zs5v9m4x";

```suggestion
    sha256 = "0049fnr02k15gr21adav33swrwxrpbananilnrp63vp5zs5v9m4x";
```
