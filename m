From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: minor cleanup
Date: Wed, 17 Feb 2021 20:08:07 +0000
Message-ID: <113400.rc577909867@nixpkgs.nixlore.dev>
In-Reply-To: <113400.rc577686841@nixpkgs.nixlore.dev>
References: <113400@nixpkgs.nixlore.dev> <113400.rc577686841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113400#discussion_r577909867
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/logrotate/default.nix b/pkgs/tools/system/logrotate/default.nix
> @@ -14,27 +14,21 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i -e 's,[a-z/]\+mail,${mailutils}/bin/mail,' configure.ac
> -    ''}
> -  '';
> -
> -  autoreconfPhase = ''
> -    ./autogen.sh
> -  '';
> +  configureFlags = [

@SuperSandro2000 sorry, busy day... I'll have to look into `strictDeps` as I haven't worked with them yet. Thanks for the suggestion and merge!
