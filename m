From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 18:32:39 +0000
Message-ID: <113406.rc577848110@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc577755640@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc577755640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577848110
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
> @@ -52,6 +52,8 @@ buildPythonPackage rec {
>      popd
>    '';
>  
> +  pythonImportsCheck = [ "sopel" ];

From my point of view, adding `pythonImportsCheck` is superfluous if the tests are ran but it's a pretty "cheap" tests and an additional safeguard.

I will continuing to add `pythonImportsCheck` for now if I touch a package.
