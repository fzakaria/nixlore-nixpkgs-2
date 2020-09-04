From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.27.2 -> 0.27.3
Date: Fri, 04 Sep 2020 21:30:25 +0000
Message-ID: <96648.rc483851265@nixpkgs.nixlore.dev>
In-Reply-To: <96648.patch.b181edb32282@nixpkgs.nixlore.dev>
References: <96648@nixpkgs.nixlore.dev> <96648.patch.b181edb32282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96648#discussion_r483851265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
> @@ -86,19 +85,14 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  postCheck = ''
> -    (cd ../tests/ && python3 runner.py)
> -  '';
> -
> -  # With CMake we have to enable samples or there won't be
> +    # With CMake we have to enable samples or there won't be

This indentation is weird here. Otherwise looks good.
