From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 29 Sep 2021 16:54:15 +0000
Message-ID: <137069.rc718711979@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.fbb90e026bd0@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.fbb90e026bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r718711979
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -5,12 +5,13 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "Keras";
> -  version = "2.4.3";
> +  pname = "keras";
> +  version = "2.6.0";
> +  format = "wheel";

Can't we build this from source?
