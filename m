From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf-bin: init at 0.12.6-1
Date: Wed, 09 Mar 2022 20:01:29 +0000
Message-ID: <144539.rc823039044@nixpkgs.nixlore.dev>
In-Reply-To: <144539.patch.bd2f419d31a8@nixpkgs.nixlore.dev>
References: <144539@nixpkgs.nixlore.dev> <144539.patch.bd2f419d31a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144539#discussion_r823039044
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, lib, fetchurl, wkhtmltopdf, xar, cpio }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "wkhtmltopdf-bin";
> +  version = "0.12.6-1";

0.12.6-2 is out
