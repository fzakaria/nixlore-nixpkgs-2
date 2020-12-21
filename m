From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 21 Dec 2020 04:26:51 +0000
Message-ID: <89793.rc546502885@nixpkgs.nixlore.dev>
In-Reply-To: <89793.patch.a6681eeec3ee@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.patch.a6681eeec3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r546502885
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15824,7 +15824,9 @@ in
>  
>    raft-canonical = callPackage ../development/libraries/raft-canonical { };
>  
> -  range-v3 = callPackage ../development/libraries/range-v3 {};
> +  range-v3 = callPackage ../development/libraries/range-v3 {
> +    stdenv = gcc9Stdenv;

https://github.com/ericniebler/range-v3/commit/a91f0e1be27a31c446452a753001d4518ef83a6b
