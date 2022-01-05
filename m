From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: mark borken
Date: Wed, 05 Jan 2022 08:02:46 +0000
Message-ID: <153561.rc778613424@nixpkgs.nixlore.dev>
In-Reply-To: <153561.rc778593890@nixpkgs.nixlore.dev>
References: <153561@nixpkgs.nixlore.dev> <153561.rc778593890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153561#discussion_r778613424
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
> @@ -201,5 +201,8 @@ in stdenv.mkDerivation rec {
>      license = licenses.gpl3;
>      maintainers = [ ];
>      platforms = platforms.unix;
> +
> +    # https://github.com/ZoneMinder/ no longer exists

I can't see the issue at all
https://pikwy.com/web/61d55053506dc35bac3ea661
