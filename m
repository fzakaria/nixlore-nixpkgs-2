From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: init at 1.30.0
Date: Wed, 05 Apr 2023 00:01:20 +0000
Message-ID: <222268.rc1157875414@nixpkgs.nixlore.dev>
In-Reply-To: <222268.rc1157873503@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev> <222268.rc1157873503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268#discussion_r1157875414
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, python3
> +, aiohttp
> +, requests
> +, setuptools
> +, typer

Committed the suggestion then squashed to one commit. Thanks for the review!
