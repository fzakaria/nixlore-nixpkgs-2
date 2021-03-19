From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 19 Mar 2021 09:58:34 +0000
Message-ID: <116826.rc597544638@nixpkgs.nixlore.dev>
In-Reply-To: <116826.r616232741@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.r616232741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r597544638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/default.nix b/pkgs/development/compilers/xa/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xa";
> +  version = "2.3.11";
> +
> +  src = fetchzip {
> +    # Old versions are moved to dists/unsupported subdirectory

we can use urls to fetch from multiple ones.
