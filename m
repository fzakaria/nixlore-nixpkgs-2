From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bytecode: 0.11.0 -> 0.12.0
Date: Sat, 03 Jul 2021 07:28:52 +0000
Message-ID: <129046.rc663331212@nixpkgs.nixlore.dev>
In-Reply-To: <129046.patch.6f4741747c89@nixpkgs.nixlore.dev>
References: <129046@nixpkgs.nixlore.dev> <129046.patch.6f4741747c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129046#discussion_r663331212
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bytecode/default.nix b/pkgs/development/python-modules/bytecode/default.nix
> @@ -2,23 +2,31 @@
> [...]
>  , aenum
>  }:
>  
>  buildPythonPackage rec {
>    pname = "bytecode";
> -  version = "0.11.0";
> +  version = "0.12.0";
> +  disabled = pythonOlder "3.6";

OK by me
