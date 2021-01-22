From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.avion: init at 0.10
Date: Fri, 22 Jan 2021 00:11:49 +0000
Message-ID: <110399.rc562280540@nixpkgs.nixlore.dev>
In-Reply-To: <110399.patch.443e4c88b555@nixpkgs.nixlore.dev>
References: <110399@nixpkgs.nixlore.dev> <110399.patch.443e4c88b555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110399#discussion_r562280540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bluepy-devices/default.nix b/pkgs/development/python-modules/bluepy-devices/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, bluepy
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "bluepy-devices";

The pname can be bluepy_devices but the name in all packages cannot.
