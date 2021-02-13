From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.capstone: aarch64 platform name
Date: Sat, 13 Feb 2021 10:43:50 +0000
Message-ID: <110548.rc575652038@nixpkgs.nixlore.dev>
In-Reply-To: <110548.rc563146205@nixpkgs.nixlore.dev>
References: <110548@nixpkgs.nixlore.dev> <110548.rc563146205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110548#discussion_r575652038
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
> @@ -1,21 +1,24 @@
> [...]
> +{ buildPythonPackage
> +, capstone
>  , fetchpatch
> +, fetchPypi
> +, lib
>  , setuptools
> -, capstone
> +, stdenv

Fixed the order.
