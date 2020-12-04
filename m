From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest_xdist: fix build
Date: Fri, 04 Dec 2020 13:48:04 +0000
Message-ID: <105878.rc536111321@nixpkgs.nixlore.dev>
In-Reply-To: <105878.rc536106972@nixpkgs.nixlore.dev>
References: <105878@nixpkgs.nixlore.dev> <105878.rc536106972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105878#discussion_r536111321
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -1,30 +1,27 @@
> [...]
>    pname = "pytest-xdist";
>    version = "2.1.0";
> +  disabled = !isPy3k;
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "82d938f1a24186520e2d9d3a64ef7d9ac7ecdf1a0659e095d18e596b8cbd0672";
> +    sha256 = "0wh6pn66nncfs6ay0n863bgyriwsgppn8flx5l7551j1lbqkinc2";

The diff is deceiving. I did not write this but rather renamed 2.nix to default.nix.
