From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataset: init at 1.5.2
Date: Sat, 01 Jan 2022 13:13:56 +0000
Message-ID: <125144.rc777108777@nixpkgs.nixlore.dev>
In-Reply-To: <125144.patch.c125daf8a21f@nixpkgs.nixlore.dev>
References: <125144@nixpkgs.nixlore.dev> <125144.patch.c125daf8a21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125144#discussion_r777108777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, sqlalchemy
> +, alembic
> +, banal
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dataset";
> +  version = "1.5.0";

Latest version is 1.5.2
