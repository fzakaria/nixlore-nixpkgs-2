From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.avion: init at 0.10
Date: Tue, 26 Jan 2021 07:56:35 +0000
Message-ID: <110399.rc564309480@nixpkgs.nixlore.dev>
In-Reply-To: <110399.rc564123071@nixpkgs.nixlore.dev>
References: <110399@nixpkgs.nixlore.dev> <110399.rc564123071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110399#discussion_r564309480
X-GitHub-Login: fabaff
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

This would revert your [previous request](https://github.com/NixOS/nixpkgs/pull/110399#pullrequestreview-573838141) to change the `pname`. Looks like that I misunderstood the comment.

The module name is `bluepy_devices`. Also, the name of source tarball starts with `bluepy_devices*` on PyPI. But it seems that PyPI is displaying the name acc. to PEP-0503 while `pip install` works with  `bluepy_devices` and  `bluepy-devices`.
