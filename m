From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ncompress: 4.2.4.6 -> 5.0
Date: Thu, 18 Feb 2021 18:28:20 +0000
Message-ID: <113590.rc578652325@nixpkgs.nixlore.dev>
In-Reply-To: <113590.rc578650291@nixpkgs.nixlore.dev>
References: <113590@nixpkgs.nixlore.dev> <113590.rc578650291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113590#discussion_r578652325
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/ncompress/default.nix b/pkgs/tools/compression/ncompress/default.nix
> @@ -1,15 +1,13 @@
>  {lib, stdenv, fetchurl}:
>  
>  stdenv.mkDerivation rec {
> -  name = "ncompress-4.2.4.6";
> +  name = "ncompress-5.0";

Yes, it could. I will add a new PR (as this one is closed)
