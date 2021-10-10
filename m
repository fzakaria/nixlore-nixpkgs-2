From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 10 Oct 2021 18:07:05 +0000
Message-ID: <133431.rc725676036@nixpkgs.nixlore.dev>
In-Reply-To: <133431.patch.c2050675d6c7@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.patch.c2050675d6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r725676036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/leatherman/default.nix b/pkgs/development/libraries/leatherman/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      owner = "puppetlabs";
>    };
>  
> +  preBuild = ''
> +    cp ${catch}/include/catch/catch.hpp src/Catch-1.10.0/single_include/catch.hpp

Why not use ln?
