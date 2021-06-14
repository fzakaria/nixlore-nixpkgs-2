From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erigon 2021-08-01
Date: Mon, 14 Jun 2021 13:00:52 +0000
Message-ID: <126750.rc650925395@nixpkgs.nixlore.dev>
In-Reply-To: <126750.patch.c708f2f92a5b@nixpkgs.nixlore.dev>
References: <126750@nixpkgs.nixlore.dev> <126750.patch.c708f2f92a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126750#discussion_r650925395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28125,8 +28127,6 @@ in
>  
>    tessera = callPackage ../applications/blockchains/tessera.nix { };
>  
> -  turbo-geth = callPackage ../applications/blockchains/turbo-geth.nix { };

Please add a throw entry to aliases.nix instead.
