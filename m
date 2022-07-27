From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Wed, 27 Jul 2022 11:40:57 +0000
Message-ID: <182981.rc930958452@nixpkgs.nixlore.dev>
In-Reply-To: <182981.rc930102272@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.rc930102272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r930958452
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/findpython/default.nix b/pkgs/development/python-modules/findpython/default.nix
> @@ -13,19 +13,16 @@
> [...]
>  
> -let
> +buildPythonPackage rec {
>    pname = "findpython";
> -  version = "0.1.6";
> -in
> -buildPythonPackage {
> -  inherit pname version;

tbh i didn't think to much about it. It's just a little cleaner and the way it seems to mostly be done.
