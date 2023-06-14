From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.genson: init at 1.2.2
Date: Wed, 14 Jun 2023 16:43:19 +0000
Message-ID: <237775.rc1229904358@nixpkgs.nixlore.dev>
In-Reply-To: <237775.patch.089dcf9e302e@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev> <237775.patch.089dcf9e302e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775#discussion_r1229904358
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, jsonschema
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "genson";
> +  version = "1.2.2";
> +  format = "setuptools";

This package uses `pyproject.toml` and setuptools as build backend.

https://github.com/wolverdude/GenSON/blob/2121a2450ceff5d90c6cabe4be8d6553c2ebca6d/pyproject.toml#L1-L3
