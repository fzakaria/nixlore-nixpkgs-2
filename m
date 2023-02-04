From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: fix Darwin build
Date: Sat, 04 Feb 2023 16:15:22 +0000
Message-ID: <214344.rc1096555043@nixpkgs.nixlore.dev>
In-Reply-To: <214344.rc1095816089@nixpkgs.nixlore.dev>
References: <214344@nixpkgs.nixlore.dev> <214344.rc1095816089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214344#discussion_r1096555043
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -67,7 +66,13 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-Ncf07ggyOnz/2SpgdmaYS2X/8Bad+J2sz8Yyx9Iri3E=";
>  
> -  nativeBuildInputs = [ nodejs remarshal ttfautohint-nox ];

Done.
