From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coapthon3: init at 1.0.1
Date: Sat, 21 Nov 2020 22:21:16 +0000
Message-ID: <104528.rc528249738@nixpkgs.nixlore.dev>
In-Reply-To: <104528.patch.f85ea6e08d00@nixpkgs.nixlore.dev>
References: <104528@nixpkgs.nixlore.dev> <104528.patch.f85ea6e08d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104528#discussion_r528249738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coapthon3/default.nix b/pkgs/development/python-modules/coapthon3/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +, lib
> +, pythonPackages }:
> +
> +pythonPackages.buildPythonPackage (with pythonPackages; rec {
> +  pname = "CoAPthon3";
> +  version = "1.0.1";
> +
> +  propagatedBuildInputs = [ cachetools ];

This belongs after fetchPypi.
