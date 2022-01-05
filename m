From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: mark borken
Date: Wed, 05 Jan 2022 07:21:35 +0000
Message-ID: <153561.rc778593890@nixpkgs.nixlore.dev>
In-Reply-To: <153561.patch.f624371e7abf@nixpkgs.nixlore.dev>
References: <153561@nixpkgs.nixlore.dev> <153561.patch.f624371e7abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153561#discussion_r778593890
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

The url is working now?
