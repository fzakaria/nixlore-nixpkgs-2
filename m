From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.napari-npe2: 0.5.1 -> 0.6.1
Date: Thu, 01 Sep 2022 09:53:55 +0000
Message-ID: <187585.rc960452070@nixpkgs.nixlore.dev>
In-Reply-To: <187585.rc956719529@nixpkgs.nixlore.dev>
References: <187585@nixpkgs.nixlore.dev> <187585.rc956719529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187585#discussion_r960452070
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
> @@ -13,11 +13,14 @@
>  , rich
>  , setuptools-scm
>  , typer
> +, build
> +, rich

When I remove these build inputs I get following error
```
       last 10 log lines:
       > buildPhase completed in 36 seconds
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./npe2-0.6.1-py2.py3-none-any.whl
       > Requirement already satisfied: pydantic in /nix/store/5m262qkll34vnvjln1ac54rih2b404s7-python3.10-pydantic-1.9.1/lib/python3.10/site-packages (from npe2==0.6.1) (1.9.1)
       > Requirement already satisfied: psygnal>=0.3.0 in /nix/store/0nr6c33yi5kddahr22v4iyk188jlcx49-python3.10-psygnal-0.3.5/lib/python3.10/site-packages (from npe2==0.6.1) (0.3.5)
       > ERROR: Could not find a version that satisfies the requirement build (from npe2) (from versions: none)
       > ERROR: No matching distribution found for build
```
