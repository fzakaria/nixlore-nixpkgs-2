From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Wed, 25 Nov 2020 00:10:12 +0000
Message-ID: <102668.rc530024618@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r530024618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdpo/default.nix b/pkgs/development/python-modules/mdpo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, fetchPypi
> +, polib
> +, pymd4c
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mdpo";
> +  version = "0.3.0";

At least ``pymd4c`` is python3.6 plus and fails to build on python27. Can you change that and check the other packages for similar version restrictions?
