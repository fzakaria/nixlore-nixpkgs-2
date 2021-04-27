From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Tue, 27 Apr 2021 12:41:20 +0000
Message-ID: <120525.rc621169335@nixpkgs.nixlore.dev>
In-Reply-To: <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r621169335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
> @@ -1,19 +1,19 @@
> -{ fetchurl, python }:
> +{ lib, fetchurl, python }:
>  assert with python.pkgs; isPy27 || isPy36 || isPy37 || isPy38 || isPy39;

For what do we need this line?
