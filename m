From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tkinter: Improve meta.description
Date: Wed, 21 Jun 2023 20:22:16 +0000
Message-ID: <239047.rc1237637739@nixpkgs.nixlore.dev>
In-Reply-To: <239047.rc1237632911@nixpkgs.nixlore.dev>
References: <239047@nixpkgs.nixlore.dev> <239047.rc1237632911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239047#discussion_r1237637739
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -25,6 +25,9 @@ buildPythonPackage {
>      patchelf --set-rpath $new_rpath $out/${py.sitePackages}/_tkinter*
>    '';
>  
> -  meta = py.meta;
> +  meta = py.meta // {
> +    # Based on first sentence from https://docs.python.org/3/library/tkinter.html
> +    description = "The standard Python interface to the Tcl/Tk GUI toolkit";

As you wish.
