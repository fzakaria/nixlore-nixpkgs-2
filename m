From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Sun, 21 Mar 2021 23:24:25 +0000
Message-ID: <112318.rc598355396@nixpkgs.nixlore.dev>
In-Reply-To: <112318.rc597986596@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev> <112318.rc597986596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#discussion_r598355396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -1,34 +1,80 @@
> [...]
> +, ujson
> +, zope_interface
>  }:
> +
>  buildPythonPackage rec {
>    pname = "autobahn";
> -  version = "20.12.3";
> +  version = "21.2.1";

It's now for 21.3.1 but as a later release of cryptography is required it has to go to `staging`.
