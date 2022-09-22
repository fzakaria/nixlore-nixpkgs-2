From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyjwt: 2.4.0 -> 2.5.0
Date: Thu, 22 Sep 2022 15:26:22 +0000
Message-ID: <192445.rc977797897@nixpkgs.nixlore.dev>
In-Reply-To: <192445.patch.247ce0911b70@nixpkgs.nixlore.dev>
References: <192445@nixpkgs.nixlore.dev> <192445.patch.247ce0911b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192445#discussion_r977797897
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
> @@ -8,13 +8,13 @@
>  
>  buildPythonPackage rec {
>    pname = "pyjwt";
> -  version = "2.4.0";
> +  version = "2.5.0";
>    disabled = pythonOlder "3.6";

Nit: This can be updated to "3.7" now, per https://github.com/jpadilla/pyjwt/pull/777.
