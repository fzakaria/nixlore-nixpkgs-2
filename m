From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pytransportnsw: init at 0.1.1
Date: Thu, 07 Oct 2021 08:53:45 +0000
Message-ID: <139736.rc723982116@nixpkgs.nixlore.dev>
In-Reply-To: <139736.rc717486663@nixpkgs.nixlore.dev>
References: <139736@nixpkgs.nixlore.dev> <139736.rc717486663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139736#discussion_r723982116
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

Are you using HACS with Home Assistant on NixOS? If so, can you contribute info on your setup to the wiki? https://nixos.wiki/wiki/Home-assistant
