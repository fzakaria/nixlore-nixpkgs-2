From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdb2pqr: init at 3.6.1
Date: Sat, 20 May 2023 01:21:54 +0000
Message-ID: <231095.rc1199516903@nixpkgs.nixlore.dev>
In-Reply-To: <231095.rc1199167393@nixpkgs.nixlore.dev>
References: <231095@nixpkgs.nixlore.dev> <231095.rc1199167393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231095#discussion_r1199516903
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7242,6 +7244,8 @@ self: super: with self; {
>  
>    pcpp = callPackage ../development/python-modules/pcpp { };
>  
> +  pdb2pqr = callPackage ../development/python-modules/pdb2pqr { };

Yes, `pdb2pqr` also has a python interface that can be extended.
