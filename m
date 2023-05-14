From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Sun, 14 May 2023 11:31:44 +0000
Message-ID: <120472.rc1193129346@nixpkgs.nixlore.dev>
In-Reply-To: <120472.rc1193126120@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.rc1193126120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r1193129346
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mung/default.nix b/pkgs/development/python-modules/mung/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pytestCheckHook
> +, scikitimage
> +, scikit-learn
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mung";
> +  version = "unstable-2022-07-10";

What is that? Is this documented somewhere?
