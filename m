From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: 3.2.1 -> 3.3.0
Date: Wed, 05 Aug 2020 07:40:07 +0000
Message-ID: <94248.rc465534008@nixpkgs.nixlore.dev>
In-Reply-To: <94248.rc465335785@nixpkgs.nixlore.dev>
References: <94248@nixpkgs.nixlore.dev> <94248.rc465335785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94248#discussion_r465534008
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -39,7 +39,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs =
>      [ cycler dateutil numpy pyparsing tornado freetype kiwisolver
> -      libpng mock pytz ]
> +      libpng mock pytz pillow ]

Fixed, sorry. I've caught some sort of a cold, so brain isn't working right half the time :(
