From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Wed, 22 Feb 2023 20:44:03 +0000
Message-ID: <217684.rc1114935956@nixpkgs.nixlore.dev>
In-Reply-To: <217684.rc1114417765@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.rc1114417765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1114935956
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, python3
> +, fetchPypi
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

fixed in https://github.com/nix-community/nix-init/commit/f9aebb3ad301d2d3d25b98648f4737d9ebb5e063, `buildPythonPackage` now declares all the inputs and only works with the python's `callPackage`, `buildPythonApplication` still uses `with python3.pkgs` like it used to
