From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.2.4 -> 2.2.5
Date: Fri, 05 Mar 2021 01:39:58 +0000
Message-ID: <113930.rc587961937@nixpkgs.nixlore.dev>
In-Reply-To: <113930.patch.66328b6949f9@nixpkgs.nixlore.dev>
References: <113930@nixpkgs.nixlore.dev> <113930.patch.66328b6949f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113930#discussion_r587961937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fishnet/default.nix b/pkgs/servers/fishnet/default.nix
> @@ -33,5 +33,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/niklasf/fishnet";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ tu-maurice ];
> +    broken = !stdenv.isLinux || !(stdenv.isx86_64 || stdenv.isAarch64);

Can we set platforms to x86_64-linux instead?
