From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Wed, 08 Nov 2023 18:52:47 +0000
Message-ID: <253203.rc1387066339@nixpkgs.nixlore.dev>
In-Reply-To: <253203.rc1387054836@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.rc1387054836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1387066339
X-GitHub-Login: SuperSamus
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

Just a reminder, this needs to be updated to support the 64 bit AM2R 1.6, https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1801405605.
