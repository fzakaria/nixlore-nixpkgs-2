From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: remove myself as a maintainer
Date: Mon, 01 Feb 2021 13:59:54 +0000
Message-ID: <111567.rc567845449@nixpkgs.nixlore.dev>
In-Reply-To: <111567.patch.79e6a1f3e275@nixpkgs.nixlore.dev>
References: <111567@nixpkgs.nixlore.dev> <111567.patch.79e6a1f3e275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111567#discussion_r567845449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -35,6 +35,5 @@ buildPythonPackage rec {
>      homepage = "https://github.com/explosion/cython-blis";
>      license = licenses.bsd3;
>      platforms = platforms.x86_64;
> -    maintainers = with maintainers; [ danieldk ];

Please leave the maintainers field empty to indicate that there is no maintainer.

```suggestion
    maintainers = with maintainers; [ ];
```
