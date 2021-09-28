From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.dash*: bump
Date: Tue, 28 Sep 2021 16:14:35 +0000
Message-ID: <139778.rc717739903@nixpkgs.nixlore.dev>
In-Reply-To: <139778.patch.69ba6afac1e9@nixpkgs.nixlore.dev>
References: <139778@nixpkgs.nixlore.dev> <139778.patch.69ba6afac1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139778#discussion_r717739903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -47,6 +49,8 @@ buildPythonPackage rec {
>        tests/unit/dash/
>    '';
>  
> +  doCheck = true;
> +

That is the default. Also pytest should be run in checkPhase, use pytestCheckHook instead.
