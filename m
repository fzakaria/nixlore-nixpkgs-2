From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 19:05:25 +0000
Message-ID: <191532.rc973618074@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973611673@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973611673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973618074
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jstyleson/default.nix b/pkgs/development/python-modules/jstyleson/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, fetchFromGitHub
> +, pytest
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "jstyleson";
> +  # The official release does not include latest commits

Last release was in 2016, last commit was in 2020.

I can revert it back to v0.0.2 if needed.
