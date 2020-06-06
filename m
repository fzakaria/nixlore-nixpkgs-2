From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyxdg: fix call to missing class field Type
Date: Sat, 06 Jun 2020 15:46:34 +0000
Message-ID: <89570.rc436278593@nixpkgs.nixlore.dev>
In-Reply-To: <89570.rc436253319@nixpkgs.nixlore.dev>
References: <89570@nixpkgs.nixlore.dev> <89570.rc436253319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89570#discussion_r436278593
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -15,6 +16,13 @@ buildPythonPackage rec {
>    # error: invalid command 'test'
>    doCheck = false;
>  
> +  patches = [ 
> +    (fetchpatch {
> +      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/merge_requests/5.patch";

Fixed
