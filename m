From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: remove myself as a maintainer
Date: Mon, 01 Feb 2021 19:05:48 +0000
Message-ID: <111567.rc568069808@nixpkgs.nixlore.dev>
In-Reply-To: <111567.rc567845449@nixpkgs.nixlore.dev>
References: <111567@nixpkgs.nixlore.dev> <111567.rc567845449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111567#discussion_r568069808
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

> Please could you point me to where this policy is described?

Consider it a good practice to make it clear that there is no maintainer and maybe someone picks it up more easily. Also counting occurrences is not a valid argument when we talk about best practices because many of the old packages do not pass the contributing guide.
