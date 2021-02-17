From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.importlib-metadata: 1.7.0 -> 3.4.0
Date: Wed, 17 Feb 2021 13:18:34 +0000
Message-ID: <113028.rc577602609@nixpkgs.nixlore.dev>
In-Reply-To: <113028.rc575711870@nixpkgs.nixlore.dev>
References: <113028@nixpkgs.nixlore.dev> <113028.rc575711870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113028#discussion_r577602609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
> @@ -8,22 +8,23 @@
> [...]
> +, toml
>  , packaging
>  }:
>  
>  buildPythonPackage rec {
>    pname = "importlib-metadata";
> -  version = "1.7.0";
> +  version = "3.4.0";

did you remove the disabled again?
