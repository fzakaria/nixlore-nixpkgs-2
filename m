From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dune-release: init at 1.3.3
Date: Thu, 25 Jun 2020 23:00:55 +0000
Message-ID: <91485.rc445883888@nixpkgs.nixlore.dev>
In-Reply-To: <91485.rc445829696@nixpkgs.nixlore.dev>
References: <91485@nixpkgs.nixlore.dev> <91485.rc445829696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91485#discussion_r445883888
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1741,6 +1741,10 @@ in
>  
>    inherit (ocamlPackages) dune dune_2;
>  
> +  dune-release = ocamlPackages.callPackage ../development/tools/ocaml/dune-release {

I guess it makes most sense to have it in `ocamlPackages`, since it exposes some if not all of its modules. Done in d12c58ae144bdb272fc4a6b4caf83430d851f26d.
