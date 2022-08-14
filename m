From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 14 Aug 2022 15:44:42 +0000
Message-ID: <185258.rc945308371@nixpkgs.nixlore.dev>
In-Reply-To: <185258.rc944669212@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.rc944669212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r945308371
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
> @@ -31,6 +32,11 @@ buildPythonPackage rec {
>      cd py
>    '';
>  
> +  postInstall = ''
> +    install -Dm 755 ../rb/lib/selenium/webdriver/atoms/getAttribute.js $out/${python.sitePackages}/selenium/webdriver/remote/getAttribute.js

It might be a good idea to create a separate PR for the selenium change as it as more chances to get merged faster.
