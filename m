From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-delete-merged-branches: init at 6.0.5
Date: Sun, 18 Oct 2020 10:01:40 +0000
Message-ID: <100758.rc507071991@nixpkgs.nixlore.dev>
In-Reply-To: <100758.rc506967296@nixpkgs.nixlore.dev>
References: <100758@nixpkgs.nixlore.dev> <100758.rc506967296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100758#discussion_r507071991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clintermission/default.nix b/pkgs/development/python-modules/clintermission/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, python3Packages, fetchFromGitHub }:
> +
> +python3Packages.buildPythonApplication rec {

Fixed that.
