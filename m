From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-magic: 0.4.18 -> 0.4.20
Date: Thu, 11 Feb 2021 16:12:14 +0000
Message-ID: <112786.rc574629617@nixpkgs.nixlore.dev>
In-Reply-To: <112786.patch.e040a832ac36@nixpkgs.nixlore.dev>
References: <112786@nixpkgs.nixlore.dev> <112786.patch.e040a832ac36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112786#discussion_r574629617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-magic/default.nix b/pkgs/development/python-modules/python-magic/default.nix
> @@ -1,28 +1,43 @@
> [...]
> -    description = "A python interface to the libmagic file type identification library";
> +  pythonImportsCheck = [ "magic" ];
> +
> +  meta = with lib; {
> +    description = "Python interface to the libmagic file type identification library";
>      homepage = "https://github.com/ahupp/python-magic";
> -    license = lib.licenses.mit;
> +    license = licenses.mit;

Maybe you want to add yourself as a maintainer.
