From: "Miepee" <Miepee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Wed, 08 Nov 2023 19:05:25 +0000
Message-ID: <253203.rc1387079744@nixpkgs.nixlore.dev>
In-Reply-To: <253203.rc1387054836@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.rc1387054836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1387079744
X-GitHub-Login: Miepee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2r-launcher/default.nix b/pkgs/games/am2r-launcher/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +, busybox
> +, openjdk
> +, patchelf
> +, fetchFromGitHub
> +, glib-networking
> +}:
> +let
> +  am2r-run = pkgsi686Linux.buildFHSEnv {

Ah thanks for the explanation. 
I did see the patch, and was wondering whether it makes sense to somehow get that into upstream. But considering that the nix-store is a very nix concept, it feels nicer having that as a patch.
