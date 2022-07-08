From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Fri, 08 Jul 2022 22:33:48 +0000
Message-ID: <177240.rc917171482@nixpkgs.nixlore.dev>
In-Reply-To: <177240.rc917058173@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.rc917058173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r917171482
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
> @@ -26,6 +26,9 @@ stdenv.mkDerivation {
>    dontWrapQtApps = true;
>  
>    postInstall = ''
> +    cd ../../..
> +    python setup.py egg_info --build-type=shiboken2

I'm not sure what you mean. Is there an alternative way to build the egg info?
