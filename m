From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] besu: 21.10.8 -> 22.4.3
Date: Wed, 13 Jul 2022 15:40:16 +0000
Message-ID: <180335.rc920231656@nixpkgs.nixlore.dev>
In-Reply-To: <180335.rc915245483@nixpkgs.nixlore.dev>
References: <180335@nixpkgs.nixlore.dev> <180335.rc915245483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180335#discussion_r920231656
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/besu/default.nix b/pkgs/applications/blockchains/besu/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "besu";
> -  version = "21.10.8";
> +  version = "22.4.3";
>  
>    src = fetchurl {
>      url = "https://hyperledger.jfrog.io/artifactory/${pname}-binaries/${pname}/${version}/${pname}-${version}.tar.gz";

That is the source whereas the jfrog archive is a binary.
