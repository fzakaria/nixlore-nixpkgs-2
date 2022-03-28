From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pep257: rename to pydocstyle, python3Packages.pytest-pep257: abandoned by upstream
Date: Mon, 28 Mar 2022 14:51:36 +0000
Message-ID: <162222.rc836521314@nixpkgs.nixlore.dev>
In-Reply-To: <162222.patch.285b1e3fc9b6@nixpkgs.nixlore.dev>
References: <162222@nixpkgs.nixlore.dev> <162222.patch.285b1e3fc9b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162222#discussion_r836521314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -75,6 +75,7 @@ mapAliases ({
>    MechanicalSoup = mechanicalsoup; # added 2021-06-01
>    pam = python-pam; # added 2020-09-07.
>    PasteDeploy = pastedeploy; # added 2021-10-07
> +  pep257 = pydocstyle; # added 2022-03-28

The commit message is not that nice here. How about : `python310Packages.pep257: merged into pydocstyle`?
