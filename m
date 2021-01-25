From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcdpass: py2 -> py3, add manpage and run tests
Date: Mon, 25 Jan 2021 12:09:55 +0000
Message-ID: <110744.rc563675327@nixpkgs.nixlore.dev>
In-Reply-To: <110744.patch.430affdff56b@nixpkgs.nixlore.dev>
References: <110744@nixpkgs.nixlore.dev> <110744.patch.430affdff56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110744#discussion_r563675327
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xkcdpass/default.nix b/pkgs/development/python-modules/xkcdpass/default.nix
> @@ -12,14 +14,21 @@ buildPythonPackage rec {
> [...]
> +    installManPage *.?
> +    install -Dm444 -t $out/share/doc/${pname} README*
> +  '';
>  
>    meta = with lib; {
> -    homepage = "https://pypi.python.org/pypi/xkcdpass/";
>      description = "Generate secure multiword passwords/passphrases, inspired by XKCD";
> +    homepage = "https://pypi.python.org/pypi/xkcdpass/";

Moving `homepage` seems unintentional.
