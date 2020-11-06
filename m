From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluetooth_battery: init at 1.2.0
Date: Fri, 06 Nov 2020 17:08:13 +0000
Message-ID: <103023.rc518886584@nixpkgs.nixlore.dev>
In-Reply-To: <103023.rc518850700@nixpkgs.nixlore.dev>
References: <103023@nixpkgs.nixlore.dev> <103023.rc518850700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103023#discussion_r518886584
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bluetooth_battery/default.nix b/pkgs/applications/misc/bluetooth_battery/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, pybluez }:
> +
> +buildPythonPackage rec {

true, must have missed that when copying the expression from another package
