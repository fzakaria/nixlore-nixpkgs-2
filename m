From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Sat, 16 Jul 2022 23:47:09 +0000
Message-ID: <179375.rc922750174@nixpkgs.nixlore.dev>
In-Reply-To: <179375.rc922711255@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev> <179375.rc922711255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#discussion_r922750174
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, appdirs
> +, requests
> +, click
> +, setuptools
> +, backends ? [ ]

Answered below.
