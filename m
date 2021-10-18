From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.dash*: bump
Date: Mon, 18 Oct 2021 13:58:44 +0000
Message-ID: <139778.rc730950952@nixpkgs.nixlore.dev>
In-Reply-To: <139778.patch.69ba6afac1e9@nixpkgs.nixlore.dev>
References: <139778@nixpkgs.nixlore.dev> <139778.patch.69ba6afac1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139778#discussion_r730950952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -34,23 +35,22 @@ buildPythonPackage rec {
>      dash-renderer
>      dash-html-components
>      dash-table
> +    setuptools

This is not used by any production code but only by setup.py https://github.com/plotly/dash/search?q=setuptools
