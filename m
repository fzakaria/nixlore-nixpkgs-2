From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Fri, 25 Feb 2022 12:01:44 +0000
Message-ID: <161547.rc814712675@nixpkgs.nixlore.dev>
In-Reply-To: <161547.patch.2ff6ffe70b8b@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.patch.2ff6ffe70b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r814712675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
> @@ -2,9 +2,11 @@
>  
>  buildGoModule rec {
>    pname = "ipfs";
> -  version = "0.11.0";
> +  version = "0.11.0"; # When updating, also check if the repo version changed and adjust repoVersion below
>    rev = "v${version}";
>  
> +  repoVersion = "11"; # Also update ipfs-migrator when changing the repo version

Is this always the minor version or just coincidence?
