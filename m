From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix escape on updateScript of fluxcd, k3s, linode-cli
Date: Sun, 03 Oct 2021 01:58:22 +0000
Message-ID: <140300.rc720754364@nixpkgs.nixlore.dev>
In-Reply-To: <140300.rc720747459@nixpkgs.nixlore.dev>
References: <140300@nixpkgs.nixlore.dev> <140300.rc720747459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140300#discussion_r720754364
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/update.sh b/pkgs/applications/networking/cluster/fluxcd/update.sh
> @@ -14,7 +14,9 @@ SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/fluxcd/flux2/archi
>  SPEC_SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/fluxcd/flux2/releases/download/${TAG}/manifests.tar.gz)
>  
>  setKV () {
> -  sed -i "s/$1 = \".*\"/$1 = \"$2\"/" ./default.nix

Done
