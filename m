From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.importlib-metadata: 1.7.0 -> 3.4.0
Date: Mon, 15 Feb 2021 10:15:11 +0000
Message-ID: <113028.rc576080713@nixpkgs.nixlore.dev>
In-Reply-To: <113028.rc575711870@nixpkgs.nixlore.dev>
References: <113028@nixpkgs.nixlore.dev> <113028.rc575711870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113028#discussion_r576080713
X-GitHub-Login: fabaff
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

Added, thanks for checking.
