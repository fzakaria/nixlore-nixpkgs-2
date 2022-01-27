From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-trovo: init at 0.1.5
Date: Thu, 27 Jan 2022 00:36:24 +0000
Message-ID: <156869.rc793163118@nixpkgs.nixlore.dev>
In-Reply-To: <156869.rc793051011@nixpkgs.nixlore.dev>
References: <156869@nixpkgs.nixlore.dev> <156869.rc793051011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156869#discussion_r793163118
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-trovo/default.nix b/pkgs/development/python-modules/python-trovo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-trovo";
> +  version = "0.1.4";

Done
