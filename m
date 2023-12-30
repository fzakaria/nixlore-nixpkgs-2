From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sat, 30 Dec 2023 06:34:56 +0000
Message-ID: <203093.rc1438480297@nixpkgs.nixlore.dev>
In-Reply-To: <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1438480297
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchFromGitHub
> +, pythonOlder
> +, ordered-set
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pylatex";
> +  version = "1.3.4";

FYI: 1.4.2 has been released. https://github.com/JelteF/PyLaTeX/tree/v1.4.2

It does not need to be worked on by this PR, but may be worthwhile as python 3.12 will be coming to mainstream nixpkgs python in the near future.
