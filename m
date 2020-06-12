From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piccata 1.0.1 -> 2.0.0
Date: Fri, 12 Jun 2020 13:44:18 +0000
Message-ID: <90105.rc439426602@nixpkgs.nixlore.dev>
In-Reply-To: <90105.rc438483113@nixpkgs.nixlore.dev>
References: <90105@nixpkgs.nixlore.dev> <90105.rc438483113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90105#discussion_r439426602
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piccata/default.nix b/pkgs/development/python-modules/piccata/default.nix
> @@ -1,16 +1,21 @@
> -{ buildPythonPackage, fetchPypi, lib, ipaddress, isPy3k }:
> +{ buildPythonPackage, fetchFromGitHub, lib, ipaddress }:
>  
>  buildPythonPackage rec {
>    pname = "piccata";
> -  version = "1.0.1";
> -  disabled = isPy3k;
> +  version = "2.0.0";

Thank you, much appreciated
