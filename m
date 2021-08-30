From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Mon, 30 Aug 2021 08:12:41 +0000
Message-ID: <135948.rc698285053@nixpkgs.nixlore.dev>
In-Reply-To: <135948.rc698069107@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev> <135948.rc698069107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#discussion_r698285053
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protonup/default.nix b/pkgs/tools/package-management/protonup/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildPythonPackage, fetchPypi, requests, configparser }:
> +
> +buildPythonPackage rec {
> +  pname = "protonup";
> +  version = "0.1.4";
> +

Oh, never mind. I forgot to specify it in the input parameters.
