From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: 2.4.0 -> 2.5.2
Date: Tue, 18 May 2021 01:59:18 +0000
Message-ID: <122943.rc633977701@nixpkgs.nixlore.dev>
In-Reply-To: <122943.rc633680823@nixpkgs.nixlore.dev>
References: <122943@nixpkgs.nixlore.dev> <122943.rc633680823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122943#discussion_r633977701
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
> @@ -59,36 +64,38 @@ buildPythonPackage rec {
> [...]
> -    ${python.interpreter} -m pytest
> -  '';
> -
>    meta = with lib; {
>      description = ".Net and Mono integration for Python";
>      homepage = "https://pythonnet.github.io";
>      license = licenses.mit;
> +    platforms = platforms.all;

Done.
