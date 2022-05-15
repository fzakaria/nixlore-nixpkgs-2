From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Sun, 15 May 2022 16:33:24 +0000
Message-ID: <173141.rc873193698@nixpkgs.nixlore.dev>
In-Reply-To: <173141.rc873161526@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.rc873161526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r873193698
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschemes/default.nix b/pkgs/development/python-modules/pyschemes/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pytestCheckHook
> +
> +
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyschemes";
> +  version = "ca6483d13159ba65ba6fc2f77b90421c40f2bbf2";

there are neither tags nor releases on Github and the date of the most recent commit doesn't fit with the version 1.0.0 date of pypi
