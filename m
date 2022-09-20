From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.9.294 -> 1.9.371
Date: Tue, 20 Sep 2022 15:31:22 +0000
Message-ID: <189133.rc975523604@nixpkgs.nixlore.dev>
In-Reply-To: <189133.rc968212996@nixpkgs.nixlore.dev>
References: <189133@nixpkgs.nixlore.dev> <189133.rc968212996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189133#discussion_r975523604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -114,6 +115,10 @@ stdenv.mkDerivation rec {
>    # Builds in 2+h with 2 cores, and ~10m with a big-parallel builder.
>    requiredSystemFeatures = [ "big-parallel" ];
>  
> +  passthru.tests = {
> +    inherit nix;
> +  };
> +

good idea, added
