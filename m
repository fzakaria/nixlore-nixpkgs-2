From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.10 -> 1.11 , lumpy: 0.3.0 -> 0.3.1
Date: Fri, 30 Oct 2020 01:51:05 +0000
Message-ID: <100814.rc514687108@nixpkgs.nixlore.dev>
In-Reply-To: <100814.rc514212066@nixpkgs.nixlore.dev>
References: <100814@nixpkgs.nixlore.dev> <100814.rc514212066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100814#discussion_r514687108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/samtools/default.nix b/pkgs/applications/science/biology/samtools/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "samtools";
> -  version = "1.10";
> +  version = "1.11";
>  
>    src = fetchurl {

We are not using the bundled library. They generated files are used and would be pointless to regenerate, right?
