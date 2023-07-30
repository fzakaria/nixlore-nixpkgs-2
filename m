From: "RikudouSage" <RikudouSage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Sun, 30 Jul 2023 21:17:19 +0000
Message-ID: <245971.rc1278619678@nixpkgs.nixlore.dev>
In-Reply-To: <245971.rc1278619007@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev> <245971.rc1278619007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#discussion_r1278619678
X-GitHub-Login: RikudouSage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gog-downloader/default.nix b/pkgs/tools/games/gog-downloader/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl, makeWrapper, lib, php }:

Is that a necessary change? If it's a common format in the repo, I'll be happy to change, even though I myself consider this syntax ugly.

I took my inspiration from [phpstan](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/php-packages/phpstan/default.nix).
