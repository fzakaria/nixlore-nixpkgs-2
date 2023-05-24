From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnushogi: fix build
Date: Wed, 24 May 2023 14:58:38 +0000
Message-ID: <233736.rc1204326242@nixpkgs.nixlore.dev>
In-Reply-To: <233736.rc1203860104@nixpkgs.nixlore.dev>
References: <233736@nixpkgs.nixlore.dev> <233736.rc1203860104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233736#discussion_r1204326242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnushogi/default.nix b/pkgs/games/gnushogi/default.nix
> @@ -10,6 +10,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0a9bsl2nbnb138lq0h14jfc5xvz7hpb2bcsj4mjn6g1hcsl4ik0y";
>    };
>  
> +  env.LDFLAGS = "-Wl,-z,muldefs";

Does that fix darwin? If so please remove the mark broken again.
