From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 09 Oct 2023 18:41:49 +0000
Message-ID: <186462.rc1350683920@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1350683920
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -24,16 +25,12 @@ stdenv.mkDerivation rec {
> [...]
> +  postPatch = ''
>      substituteInPlace ./src/checkUmask.sh \
>        --replace "/bin/bash" "${bash}/bin/bash"
>  
>      substituteInPlace ./src/hg/sqlEnvTest.sh \
>        --replace "which mysql_config" "${which}/bin/which ${libmysqlclient}/bin/mysql_config"
> -
> -    runHook postPatch

?
