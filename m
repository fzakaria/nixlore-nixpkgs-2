From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pytransportnsw: init at 0.1.1
Date: Tue, 28 Sep 2021 11:37:39 +0000
Message-ID: <139736.rc717486663@nixpkgs.nixlore.dev>
In-Reply-To: <139736.patch.589c45e30337@nixpkgs.nixlore.dev>
References: <139736@nixpkgs.nixlore.dev> <139736.patch.589c45e30337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139736#discussion_r717486663
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytransportnswv2/default.nix b/pkgs/development/python-modules/pytransportnswv2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, fetchPypi
> +, pythonOlder
> +, gtfs-realtime-bindings
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytransportnswv2";

Package unused?
