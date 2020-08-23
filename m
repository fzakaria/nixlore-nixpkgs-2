From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write_stylus: refactor (sha256)
Date: Sun, 23 Aug 2020 09:07:58 +0000
Message-ID: <96029.rc475194006@nixpkgs.nixlore.dev>
In-Reply-To: <96029.patch.4bca06b003c1@nixpkgs.nixlore.dev>
References: <96029@nixpkgs.nixlore.dev> <96029.patch.4bca06b003c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96029#discussion_r475194006
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -4,7 +4,7 @@ let
>    # license: Free for commercial use
>    desktopIcon = fetchurl {
>      url = "https://www.iconfinder.com/icons/50835/download/png/256";
> -    sha256 = "0abdya42yf9alxbsmc2nf8jwld50zfria6z3d4ncvp1zw2a9jhb8";
> +    sha256 = "19r5vdxfrnw6alnvcdmyhxz0gcw5577j20592gnhnjmjin3kg7qv";

The upstream release has an icon in its archive, `Write/Write144x144.png`, can we use that instead to avoid future hash mismatches?
