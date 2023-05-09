From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: 0.3.0-alpha.37 -> 0.3.3
Date: Tue, 09 May 2023 02:09:31 +0000
Message-ID: <230778.rc1188046223@nixpkgs.nixlore.dev>
In-Reply-To: <230778.patch.e7216a4afd41@nixpkgs.nixlore.dev>
References: <230778@nixpkgs.nixlore.dev> <230778.patch.e7216a4afd41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230778#discussion_r1188046223
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pict-rs/default.nix b/pkgs/servers/web-apps/pict-rs/default.nix
> @@ -13,17 +13,22 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-21yfsCicn2bjSNEMMWDG8wvnw10uT3M1L3cXCUhc24c=";
> +    sha256 = "mEZBFDR+/aMRFw54Yq+f1gyEz8H+5IggNCpzv3UdDFg=";
>    };
>  
> -  cargoSha256 = "sha256-F/mqdIjF5QOq5Plnq0DyeFP1+b7dCBcoU9iFxzcaZws=";
> +  cargoLock = {

is it wrong to use cargoLock like this in nixpkgs? 0.3 has a git dependency that was a fork of a package, and the fork was never merged. I don't want to publish a version of that fork just for pict-rs since I dropped the dependency for 0.4 anyway
