From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latexify-py: init at 0.2.0
Date: Wed, 16 Nov 2022 12:36:28 +0000
Message-ID: <201349.rc1023939012@nixpkgs.nixlore.dev>
In-Reply-To: <201349.rc1023379911@nixpkgs.nixlore.dev>
References: <201349@nixpkgs.nixlore.dev> <201349.rc1023379911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201349#discussion_r1023939012
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latexify/default.nix b/pkgs/development/python-modules/latexify/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, hatchling
> +, dill
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "latexify";

Done in 1cd546a22b6506156087e4b4d5bc2508223f72e2
