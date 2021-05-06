From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyialarm: init at 1.5
Date: Thu, 06 May 2021 21:48:16 +0000
Message-ID: <121837.rc627786909@nixpkgs.nixlore.dev>
In-Reply-To: <121837.rc626896338@nixpkgs.nixlore.dev>
References: <121837@nixpkgs.nixlore.dev> <121837.rc626896338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121837#discussion_r627786909
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyialarm/default.nix b/pkgs/development/python-modules/pyialarm/default.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, buildPythonPackage
> +, dicttoxml
> +, fetchFromGitHub
> +, pythonOlder
> +, xmltodict

I would love to have something like `isort` that is hooked into `nixpkgs-fmt` for the input.
