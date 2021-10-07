From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pytransportnsw: init at 0.1.1
Date: Thu, 07 Oct 2021 08:08:59 +0000
Message-ID: <139736.rc723946573@nixpkgs.nixlore.dev>
In-Reply-To: <139736.rc717486663@nixpkgs.nixlore.dev>
References: <139736@nixpkgs.nixlore.dev> <139736.rc717486663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139736#discussion_r723946573
X-GitHub-Login: fabaff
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

Is used by a HACS integration and more or less a simple copy of `pytransportnsw`.
