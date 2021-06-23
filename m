From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snakemake: 6.0.5 -> 6.5.0
Date: Wed, 23 Jun 2021 14:35:52 +0000
Message-ID: <127829.rc657166068@nixpkgs.nixlore.dev>
In-Reply-To: <127829.rc656999472@nixpkgs.nixlore.dev>
References: <127829@nixpkgs.nixlore.dev> <127829.rc656999472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127829#discussion_r657166068
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stopit/default.nix b/pkgs/development/python-modules/stopit/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "stopit";
> +  version = "1.1.2";
> +
> +  # tests are missing from the PyPi tarball

no
