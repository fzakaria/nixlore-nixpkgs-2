From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: stdenv.lib -> lib
Date: Sun, 17 Jan 2021 21:52:18 +0000
Message-ID: <109665.rc559243790@nixpkgs.nixlore.dev>
In-Reply-To: <109665.rc559235820@nixpkgs.nixlore.dev>
References: <109665@nixpkgs.nixlore.dev> <109665.rc559235820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109665#discussion_r559243790
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
> @@ -2,7 +2,7 @@ import ./make-test-python.nix ({ pkgs, ...} :
>  
>  {
>    name = "searx";
> -  meta = with pkgs.stdenv.lib.maintainers; {
> +  meta = with pkgs.lib.maintainers; {

Not sure, but I prefer not to do this in this commit anyway.

Most of other modules use `pkgs.lib` at the moment.
