From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buku: make bukuserver optional
Date: Sat, 22 Jan 2022 19:04:50 +0000
Message-ID: <156190.rc790174908@nixpkgs.nixlore.dev>
In-Reply-To: <156190.patch.555111f1a90a@nixpkgs.nixlore.dev>
References: <156190@nixpkgs.nixlore.dev> <156190.patch.555111f1a90a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156190#discussion_r790174908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -40,27 +55,16 @@ with python3'.pkgs; buildPythonApplication rec {
>      flake8
>      pyyaml
>      mypy-extensions
> +    click

pytest-cov, pylint and flake8 should be removed. They only check cosmetic stuff and often break for no good reason.
