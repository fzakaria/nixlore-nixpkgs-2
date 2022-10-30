From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmseqs2: init at 14-7e284
Date: Sun, 30 Oct 2022 10:51:07 +0000
Message-ID: <198609.rc1008831936@nixpkgs.nixlore.dev>
In-Reply-To: <198609.rc1008826067@nixpkgs.nixlore.dev>
References: <198609@nixpkgs.nixlore.dev> <198609.rc1008826067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198609#discussion_r1008831936
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, enableMpi ? (false && !stdenv.isDarwin)
> +, mpi
> +, openmp
> +, zlib
> +, bzip2
> +}:
> +
> +with lib;

I followed the nixos/modules' code, but it is very few in pkgs. I will change it.
Thank you!
