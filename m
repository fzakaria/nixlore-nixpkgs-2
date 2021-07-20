From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Tue, 20 Jul 2021 14:29:24 +0000
Message-ID: <130617.rc673176847@nixpkgs.nixlore.dev>
In-Reply-To: <130617.patch.d96f1bc3211f@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.patch.d96f1bc3211f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r673176847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streaming-form-data/default.nix b/pkgs/development/python-modules/streaming-form-data/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, isPy3k,
> +cython, mypy, numpy, pytest, requests-toolbelt }:
> +
> +buildPythonPackage rec {
> +  pname = "streaming-form-data";
> +  version = "1.8.1";
> +  disabled = !isPy3k;

Please use pythonOlder.
