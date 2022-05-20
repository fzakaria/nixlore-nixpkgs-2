From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.hatchling: 0.25.0 -> 1.0.0
Date: Fri, 20 May 2022 07:38:35 +0000
Message-ID: <173450.rc877835982@nixpkgs.nixlore.dev>
In-Reply-To: <173450.rc875512400@nixpkgs.nixlore.dev>
References: <173450@nixpkgs.nixlore.dev> <173450.rc875512400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173450#discussion_r877835982
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -15,21 +15,21 @@
> [...]
>  buildPythonPackage {
>    inherit pname version;
>    format = "pyproject";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-k/bjZvGaOjZshVr6w3Jb7XaC1dAOlIaraFQKCth2ZII=";
> +    hash = "d235a5fa8aff89e8d9d6d4033594aa4c3bc00ec5e31d3e80c153bfcf951b4f98";

> Ideally we would use hash instead of sha256

I actually disagree in the case of `fetchPypi`. It's nice to be able to compare to the hash on pypi.org.
