From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.5.2.1-1
Date: Fri, 26 Mar 2021 03:38:49 +0000
Message-ID: <117646.rc601995813@nixpkgs.nixlore.dev>
In-Reply-To: <117646.patch.e87e9f5255fb@nixpkgs.nixlore.dev>
References: <117646@nixpkgs.nixlore.dev> <117646.patch.e87e9f5255fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117646#discussion_r601995813
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,20 +1,25 @@
> [...]
> +# This package is intended to be reworked, it is temporarily using a fork since
> +# the original developer used a non-standard method of specifying .gitmodules.
> +# https://github.com/nullgemm/ly/pull/279
>  
>  stdenv.mkDerivation rec {
>    pname = "ly";
> -  version = "0.2.1";
> +  version = "master";

you should use a more concrete version number
