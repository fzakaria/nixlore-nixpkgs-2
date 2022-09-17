From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:51:45 +0000
Message-ID: <191532.rc973611673@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.6505d75bd1aa@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.6505d75bd1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973611673
X-GitHub-Login: SuperSandro2000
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

Yes, that pretty common but why do we need those commits?
