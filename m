From: "RikudouSage" <RikudouSage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Sun, 30 Jul 2023 21:15:07 +0000
Message-ID: <245971.rc1278619529@nixpkgs.nixlore.dev>
In-Reply-To: <245971.rc1278619046@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev> <245971.rc1278619046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#discussion_r1278619529
X-GitHub-Login: RikudouSage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gog-downloader/default.nix b/pkgs/tools/games/gog-downloader/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +let
> +  pname = "gog-downloader";
> +  version = "1.2.3";
> +  hash = "0kv09vmrz6dcjvaf2sw89cpb14wdr01r1kkzg84szfxwzr5bcc9p";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version hash;

Why? It was intentionally above to have all the often changeable configuration above everything else and visible at the first glance.

I took my inspiration from [phpstan](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/php-packages/phpstan/default.nix).
