From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.google_cloud_dataproc: Fix package by adding missing dependencies
Date: Sat, 10 Oct 2020 19:11:58 +0000
Message-ID: <100138.rc502822465@nixpkgs.nixlore.dev>
In-Reply-To: <100138.rc502780213@nixpkgs.nixlore.dev>
References: <100138@nixpkgs.nixlore.dev> <100138.rc502780213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100138#discussion_r502822465
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proto-plus/default.nix b/pkgs/development/python-modules/proto-plus/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.10.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0n8ia51jg2dkab2sf0qnh39bssqhz65ybcqr78f3zzf7ja923lkr";
> +  };
> +
> +  checkInputs = [];

Removed.
