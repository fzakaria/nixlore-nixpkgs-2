From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minichlink: init at version bbe0e83
Date: Tue, 18 Jul 2023 19:31:49 +0000
Message-ID: <243828.rc1267228937@nixpkgs.nixlore.dev>
In-Reply-To: <243828.patch.6c6c961dd4e2@nixpkgs.nixlore.dev>
References: <243828@nixpkgs.nixlore.dev> <243828.patch.6c6c961dd4e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243828#discussion_r1267228937
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18855,6 +18855,8 @@ with pkgs;
>  
>    md-tangle = callPackage ../development/tools/literate-programming/md-tangle { };
>  
> +  minichlink = callPackage ../development/embedded/minichlink { };

these lines are in the first maintainer commit, should be moved to the second
