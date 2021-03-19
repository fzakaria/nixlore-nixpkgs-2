From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 19 Mar 2021 13:09:51 +0000
Message-ID: <116826.rc597664082@nixpkgs.nixlore.dev>
In-Reply-To: <116826.rc597544638@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.rc597544638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r597664082
X-GitHub-Login: OPNA2608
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

While rebasing I noticed that the package was already submitted by someone else since I started working on this. I've dropped my version and added `urls` to the affected packages instead.
