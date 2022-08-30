From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Tue, 30 Aug 2022 15:19:32 +0000
Message-ID: <188280.rc958621103@nixpkgs.nixlore.dev>
In-Reply-To: <188280.patch.ee51f569cc06@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev> <188280.patch.ee51f569cc06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r958621103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picobox/default.nix b/pkgs/development/python-modules/picobox/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, setuptools-scm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "picobox";
> +  version = "2.2.0";
> +
> +  disabled = isPy27;

This should be pythonOlder "3.7"
