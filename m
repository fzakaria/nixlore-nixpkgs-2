From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.imapclient: 2.2.0 -> 2.3.1
Date: Thu, 18 Aug 2022 18:11:49 +0000
Message-ID: <187108.rc949450361@nixpkgs.nixlore.dev>
In-Reply-To: <187108.patch.e3ff5b9df841@nixpkgs.nixlore.dev>
References: <187108@nixpkgs.nixlore.dev> <187108.patch.e3ff5b9df841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187108#discussion_r949450361
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imapclient/default.nix b/pkgs/development/python-modules/imapclient/default.nix
> @@ -3,23 +3,24 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "imapclient";
> -  version = "2.2.0";
> +  version = "2.3.1";
> +
> +  format = "setuptools";

Ist `setuptools` the default format? Is this required?
