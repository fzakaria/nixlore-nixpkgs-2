From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pillowfight: fix description
Date: Thu, 01 Oct 2020 06:23:13 +0000
Message-ID: <99218.rc498008023@nixpkgs.nixlore.dev>
In-Reply-To: <99218.rc498007462@nixpkgs.nixlore.dev>
References: <99218@nixpkgs.nixlore.dev> <99218.rc498007462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99218#discussion_r498008023
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillowfight/default.nix b/pkgs/development/python-modules/pillowfight/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ pillow ];
>  
>    meta = with stdenv.lib; {
> -    description = "Pillow Fight";
> +    description = "Eases the transition from PIL to Pillow for Python packages.";

Thanks, fixed.
