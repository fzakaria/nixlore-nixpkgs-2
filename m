From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: post-release spring cleaning and upgrade to 8.0 as default
Date: Thu, 03 Jun 2021 14:26:27 +0000
Message-ID: <125500.rc644840637@nixpkgs.nixlore.dev>
In-Reply-To: <125500.patch.d0bc04ff70c2@nixpkgs.nixlore.dev>
References: <125500@nixpkgs.nixlore.dev> <125500.patch.d0bc04ff70c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125500#discussion_r644840637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12296,13 +12296,6 @@ in
>    php74Extensions = recurseIntoAttrs php74.extensions;
>    php74Packages = recurseIntoAttrs php74.packages;
>  
> -  # Import PHP73 interpreter, extensions and packages
> -  php73 = callPackage ../development/interpreters/php/7.3.nix {

I think we should add an alias for this to prevent eval errors.
