From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brotlicffi: init at 1.0.9.2
Date: Thu, 29 Jul 2021 06:48:08 +0000
Message-ID: <131896.rc678871848@nixpkgs.nixlore.dev>
In-Reply-To: <131896.rc678694552@nixpkgs.nixlore.dev>
References: <131896@nixpkgs.nixlore.dev> <131896.rc678694552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131896#discussion_r678871848
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, fetchFromGitHub
> +, buildPythonPackage
> +, pythonOlder
> +, cffi
> +, brotli
> +, pytestCheckHook

Thanks, removed.
