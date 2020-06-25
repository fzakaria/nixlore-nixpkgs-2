From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dune-release: init at 1.3.3
Date: Thu, 25 Jun 2020 20:49:18 +0000
Message-ID: <91485.rc445829696@nixpkgs.nixlore.dev>
In-Reply-To: <91485.patch.d12c58ae144b@nixpkgs.nixlore.dev>
References: <91485@nixpkgs.nixlore.dev> <91485.patch.d12c58ae144b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91485#discussion_r445829696
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1741,6 +1741,10 @@ in
>  
>    inherit (ocamlPackages) dune dune_2;
>  
> +  dune-release = ocamlPackages.callPackage ../development/tools/ocaml/dune-release {

This should be moved inside `ocamlPackages` or receive it as argument.
