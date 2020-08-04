From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: 3.2.1 -> 3.3.0
Date: Tue, 04 Aug 2020 21:17:34 +0000
Message-ID: <94248.rc465335785@nixpkgs.nixlore.dev>
In-Reply-To: <94248.patch.b2ceb2363cb1@nixpkgs.nixlore.dev>
References: <94248@nixpkgs.nixlore.dev> <94248.patch.b2ceb2363cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94248#discussion_r465335785
X-GitHub-Login: jonringer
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

pillow needs to be added to the top of the file.

It's currently "undefined"
