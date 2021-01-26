From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.avion: init at 0.10
Date: Tue, 26 Jan 2021 09:36:48 +0000
Message-ID: <110399.rc564370754@nixpkgs.nixlore.dev>
In-Reply-To: <110399.rc564123071@nixpkgs.nixlore.dev>
References: <110399@nixpkgs.nixlore.dev> <110399.rc564123071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110399#discussion_r564370754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bluepy-devices/default.nix b/pkgs/development/python-modules/bluepy-devices/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, bluepy
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "bluepy_devices";

> This would revert your previous request to change the pname. Looks like that I misunderstood the comment.

I have talked to jonringer in the meantime and new packages should follow the pep (PEP503?) that converts _ to -.
