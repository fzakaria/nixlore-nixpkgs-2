From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Mon, 10 Aug 2020 11:18:48 +0000
Message-ID: <94930.rc467836632@nixpkgs.nixlore.dev>
In-Reply-To: <94930.rc467792392@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.rc467792392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r467836632
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikits-odes/default.nix b/pkgs/development/python-modules/scikits-odes/default.nix
> @@ -18,6 +19,8 @@ buildPythonPackage rec {
>    pname = "scikits.odes";
>    version = "2.6.1";
>  
> +  disabledIf = isPy2;

I think it is part of the python's interpreter's attributes, but it is not available in the scope of `python-modules.nix`'s `callPackage` function.
