From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandoc: init at 2.4
Date: Sun, 19 Mar 2023 20:43:04 +0000
Message-ID: <222053.rc1141465654@nixpkgs.nixlore.dev>
In-Reply-To: <222053.rc1141460146@nixpkgs.nixlore.dev>
References: <222053@nixpkgs.nixlore.dev> <222053.rc1141460146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222053#discussion_r1141465654
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc/default.nix b/pkgs/development/python-modules/pandoc/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, lib
> +, plumbum
> +, ply
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pandoc";
> +  version = "2.3";

Changed. Project's dependencies suggest that it should work with Python 3.6 or higher. Does nixpkgs have some automatic crawler that will bump this value when Python 3.7 is EOL?
