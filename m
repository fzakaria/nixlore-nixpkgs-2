From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 16:49:49 +0000
Message-ID: <113406.rc577774274@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc577755640@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc577755640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577774274
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
> @@ -52,6 +52,8 @@ buildPythonPackage rec {
>      popd
>    '';
>  
> +  pythonImportsCheck = [ "sopel" ];

That does sound better. It's on the TODO list to add a check to hammering/@r-rmcgibbo for "pytest ran zero tests", but failing inside `pytestCheckHook` is obviously much more robust than a "suggestion" from a bot.
