From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: 6.1.2 -> 6.2.2
Date: Sat, 20 Feb 2021 07:33:05 +0000
Message-ID: <113382.rc579615755@nixpkgs.nixlore.dev>
In-Reply-To: <113382.patch.84d6dfc4aa22@nixpkgs.nixlore.dev>
References: <113382@nixpkgs.nixlore.dev> <113382.patch.84d6dfc4aa22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113382#discussion_r579615755
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
> @@ -75,13 +75,12 @@ buildPythonPackage rec {
>      preDistPhases+=" pytestcachePhase"
>    '';
>  
> -  pythonImportsCheck = [
> -    "pytest"
> -  ];
> +  pythonImportsCheck = [ "pytest" ];

Please undo this change.
Having items on a separate line is preferable as it makes merge conflicts easier to resolve.
