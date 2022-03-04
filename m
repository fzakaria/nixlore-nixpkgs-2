From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Fri, 04 Mar 2022 11:27:06 +0000
Message-ID: <162538.rc819491138@nixpkgs.nixlore.dev>
In-Reply-To: <162538.rc819480943@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.rc819480943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r819491138
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "rasterio";
> -  version = "1.2.6";
> +  version = "4";

I have a fixup queued locally. Stuck building because of failed `proj` build.
