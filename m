From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Sun, 26 Mar 2023 05:36:42 +0000
Message-ID: <219815.rc1148480347@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1141160585@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1141160585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1148480347
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pytest
> +, pythonOlder
> +, cudaSupport ? false
> +, cudatoolkit

Yay! Now it just needs to get merged (somewhat difficult given the large number of rebuilds)!
