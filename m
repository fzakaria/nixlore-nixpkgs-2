From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlibsWrapper: remove deprecated and now unused wrapper package
Date: Tue, 27 Dec 2022 12:19:29 +0000
Message-ID: <207938.rc1057646866@nixpkgs.nixlore.dev>
In-Reply-To: <207938.patch.3c478e4b5db3@nixpkgs.nixlore.dev>
References: <207938@nixpkgs.nixlore.dev> <207938.patch.3c478e4b5db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207938#discussion_r1057646866
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1626,6 +1626,7 @@ mapAliases ({
>    xfceUnstable = xfce4-14; # Added 2019-09-17
>    xineLib = xine-lib; # Added 2021-04-27
>    xineUI = xine-ui; # Added 2021-04-27
> +  xlibsWrapper = throw "'xlibsWrapper' has been replaced by it's constituents"; # Converted to throw 2022-12-27

It should be `its`, not `it's`. Thank you for your working on deprecating this old meta package :-)
