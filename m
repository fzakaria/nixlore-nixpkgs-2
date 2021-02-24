From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.readme_renderer: 28.0 -> 29.0
Date: Wed, 24 Feb 2021 11:41:01 +0000
Message-ID: <114218.rc581888711@nixpkgs.nixlore.dev>
In-Reply-To: <114218.rc581870510@nixpkgs.nixlore.dev>
References: <114218@nixpkgs.nixlore.dev> <114218.rc581870510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114218#discussion_r581888711
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readme_renderer/default.nix b/pkgs/development/python-modules/readme_renderer/default.nix
> @@ -1,40 +1,45 @@
> [...]
> +, pythonOlder
>  }:
>  
>  buildPythonPackage rec {
>    pname = "readme_renderer";
> -  version = "28.0";
> +  version = "29.0";
> +  disabled = pythonOlder "3.5";

Ähh, damn copy-&-paste...
