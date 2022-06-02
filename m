From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Thu, 02 Jun 2022 10:42:17 +0000
Message-ID: <175653.rc887815086@nixpkgs.nixlore.dev>
In-Reply-To: <175653.rc886309729@nixpkgs.nixlore.dev>
References: <175653@nixpkgs.nixlore.dev> <175653.rc886309729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653#discussion_r887815086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -33,7 +33,7 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

Didn't read the checklist. My suggestion is to merge as is because we don't do it different for other packages.
