From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.avion: init at 0.10
Date: Mon, 25 Jan 2021 23:57:14 +0000
Message-ID: <110399.rc564123071@nixpkgs.nixlore.dev>
In-Reply-To: <110399.patch.443e4c88b555@nixpkgs.nixlore.dev>
References: <110399@nixpkgs.nixlore.dev> <110399.patch.443e4c88b555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110399#discussion_r564123071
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

```suggestion
  pname = "bluepy-devices";
```
