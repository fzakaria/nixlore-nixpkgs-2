From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dev mysql connector
Date: Mon, 13 Jun 2022 06:36:11 +0000
Message-ID: <177189.rc895369881@nixpkgs.nixlore.dev>
In-Reply-To: <177189.rc894796640@nixpkgs.nixlore.dev>
References: <177189@nixpkgs.nixlore.dev> <177189.rc894796640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177189#discussion_r895369881
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
> @@ -43,8 +44,11 @@ buildPythonPackage rec {
>    # Tests require a running MySQL instance
>    doCheck = false;
>  
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [
> +    gcc

 #177198 indeed looks better, thanks.
