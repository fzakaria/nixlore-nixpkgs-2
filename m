From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Thu, 21 Jan 2021 15:53:10 +0000
Message-ID: <110336.rc561991275@nixpkgs.nixlore.dev>
In-Reply-To: <110336.rc561884551@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.rc561884551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561991275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
> @@ -0,0 +1,12 @@
> +{ lib, buildPythonPackage, isPy3k, pkgs, pytest, pytestrunner, typing }:

It shouldn't cause on with the change in https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561884997.
