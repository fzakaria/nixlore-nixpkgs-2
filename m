From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.radon: init at 6.0.1
Date: Sat, 07 Oct 2023 18:35:28 +0000
Message-ID: <257044.rc1349559863@nixpkgs.nixlore.dev>
In-Reply-To: <257044.rc1349439024@nixpkgs.nixlore.dev>
References: <257044@nixpkgs.nixlore.dev> <257044.rc1349439024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257044#discussion_r1349559863
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radon/default.nix b/pkgs/development/python-modules/radon/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, mando
> +, colorama
> +, pytest-mock
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "radon";
> +  version = "6.0.1";

Hm, with `pyproject = true;` and adding `poetry-core` to `nativeBuildInputs` the `result/bin` is not created at all. Am I missing something?
