From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.slugid: init 2.0.0
Date: Mon, 15 Nov 2021 12:06:48 +0000
Message-ID: <141409.rc749265691@nixpkgs.nixlore.dev>
In-Reply-To: <141409.patch.4a8cc41e28b7@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev> <141409.patch.4a8cc41e28b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409#discussion_r749265691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "McBxGRi8KqVhe2Xez5k4G67R5wBCCoh41dRsTKW4xMA=";
> +  };
> +
> +  pythonImportsCheck = [
> +    "slugid"
> +  ];
> +
> +  doCheck = false; # has no tests

```suggestion
  doCheck = false; # has no tests

  pythonImportsCheck = [
    "slugid"
  ];

```
