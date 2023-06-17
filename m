From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.uv: init at 0.3.0
Date: Sat, 17 Jun 2023 21:50:18 +0000
Message-ID: <238329.rc1233138730@nixpkgs.nixlore.dev>
In-Reply-To: <238329.patch.29c09a204b62@nixpkgs.nixlore.dev>
References: <238329@nixpkgs.nixlore.dev> <238329.patch.29c09a204b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238329#discussion_r1233138730
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/uv/default.nix b/pkgs/development/php-packages/uv/default.nix
> @@ -0,0 +1,17 @@
> +{ buildPecl, lib, libuv }:
> +
> +buildPecl {

I have nothing against not specifying the `src` attribute since the `buildPecl` wrapper will automatically download the sources from `pecl.php.net`... but I would have prefered to use Github instead.
