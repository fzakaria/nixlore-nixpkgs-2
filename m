From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: 8.40 -> 8.5.0
Date: Tue, 23 Mar 2021 09:56:38 +0000
Message-ID: <117318.rc599422182@nixpkgs.nixlore.dev>
In-Reply-To: <117318.patch.f67ff2c2ff3e@nixpkgs.nixlore.dev>
References: <117318@nixpkgs.nixlore.dev> <117318.patch.f67ff2c2ff3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117318#discussion_r599422182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -36,9 +38,20 @@ buildPythonPackage rec {
>      wheel
>    ];
>  
> +  checkInputs = [
> +    pytest

Can you try again if the tests work? Maybe also convert it to pytestCheckHook.
