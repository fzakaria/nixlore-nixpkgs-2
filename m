From: "sven-of-cord" <sven-of-cord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] spr: init at 1.3.2
Date: Fri, 17 Jun 2022 09:41:43 +0000
Message-ID: <177936.rc899955636@nixpkgs.nixlore.dev>
In-Reply-To: <177936.rc899556331@nixpkgs.nixlore.dev>
References: <177936@nixpkgs.nixlore.dev> <177936.rc899556331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177936#discussion_r899955636
X-GitHub-Login: sven-of-cord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16325,6 +16325,8 @@ with pkgs;
>  
>    spooles = callPackage ../development/libraries/science/math/spooles {};
>  
> +  spr= callPackage ../development/tools/spr {};

Thanks @fabaff! I fixed this.

(Also fixed a Darwin build error below, so all looks okay now.)
