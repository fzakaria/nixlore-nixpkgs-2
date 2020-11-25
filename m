From: "mondeja" <mondeja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Wed, 25 Nov 2020 07:51:25 +0000
Message-ID: <102668.rc530166727@nixpkgs.nixlore.dev>
In-Reply-To: <102668.rc530024618@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.rc530024618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r530166727
X-GitHub-Login: mondeja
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

mdpo is Python3.6+ also and the current version is 0.3.5
