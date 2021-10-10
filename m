From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python minor package set update
Date: Sun, 10 Oct 2021 16:45:06 +0000
Message-ID: <141037.rc725666221@nixpkgs.nixlore.dev>
In-Reply-To: <141037@nixpkgs.nixlore.dev>
References: <141037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141037#discussion_r725666221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlsoup/default.nix b/pkgs/development/python-modules/sqlsoup/default.nix
> @@ -14,8 +14,9 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      description = "A one step database access tool, built on the SQLAlchemy ORM";
> -    homepage = "https://bitbucket.org/zzzeek/sqlsoup";
> +    homepage = "https://github.com/zzzeek/sqlsoup";
>      license = licenses.mit;
>      maintainers = [ maintainers.globin ];
> +    broken = true; # incompatible with sqlalchemy>=1.4 and unmaintained since 2016

Maybe we can drop the package.
