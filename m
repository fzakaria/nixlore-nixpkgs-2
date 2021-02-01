From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: remove myself as a maintainer
Date: Mon, 01 Feb 2021 14:32:46 +0000
Message-ID: <111567.rc567868742@nixpkgs.nixlore.dev>
In-Reply-To: <111567.rc567845449@nixpkgs.nixlore.dev>
References: <111567@nixpkgs.nixlore.dev> <111567.rc567845449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111567#discussion_r567868742
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -35,6 +35,5 @@ buildPythonPackage rec {
>      homepage = "https://github.com/explosion/cython-blis";
>      license = licenses.bsd3;
>      platforms = platforms.x86_64;
> -    maintainers = with maintainers; [ danieldk ];

Please could you point me to where this policy is described? Out of the 14901 `default.nix` files that we have in the `pkgs` directory, 2922 have no maintainers attribute, whereas there are 510 with an empty maintainer list.
