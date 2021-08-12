From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Thu, 12 Aug 2021 09:48:07 +0000
Message-ID: <131526.rc687560447@nixpkgs.nixlore.dev>
In-Reply-To: <131526.patch.a584cc21561c@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev> <131526.patch.a584cc21561c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#discussion_r687560447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ush/default.nix b/pkgs/development/python-modules/ush/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +buildPythonPackage rec {
> +  pname = "ush";
> +  version = "3.1.0";
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version format;

Can we download a source archive?
