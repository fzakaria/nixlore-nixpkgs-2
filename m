From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.astropy: unbreak
Date: Mon, 28 Dec 2020 01:21:20 +0000
Message-ID: <107770.rc549185960@nixpkgs.nixlore.dev>
In-Reply-To: <107770.patch.7ef5a93fe1a3@nixpkgs.nixlore.dev>
References: <107770@nixpkgs.nixlore.dev> <107770.patch.7ef5a93fe1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107770#discussion_r549185960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy-extension-helpers/default.nix b/pkgs/development/python-modules/astropy-extension-helpers/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "extension-helpers";
> +  format = "pyproject";
> +  version = "0.1";
> +
> +  doCheck = false;

please comment as to why this is necessary
