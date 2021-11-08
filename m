From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Mon, 08 Nov 2021 17:14:36 +0000
Message-ID: <142708.rc744932486@nixpkgs.nixlore.dev>
In-Reply-To: <142708.patch.818b88aa9c4b@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.patch.818b88aa9c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r744932486
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, buildPythonPackage
> +, pythonOlder
> +, fetchPypi
> +, poetry-core
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "generic";

nothing against your PR, just the package name -_-
