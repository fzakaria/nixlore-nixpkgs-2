From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nunavut: 0.6.2 -> 1.0.1
Date: Fri, 05 Feb 2021 20:17:50 +0000
Message-ID: <112072.rc571226265@nixpkgs.nixlore.dev>
In-Reply-To: <112072.patch.adbbf9c2fc45@nixpkgs.nixlore.dev>
References: <112072@nixpkgs.nixlore.dev> <112072.patch.adbbf9c2fc45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112072#discussion_r571226265
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nunavut/default.nix b/pkgs/development/python-modules/nunavut/default.nix
> @@ -1,13 +1,19 @@
> -{ lib, buildPythonPackage, pythonOlder, fetchPypi, pydsdl }:
> +{ lib
> +, buildPythonPackage
> +, pythonOlder
> +, fetchPypi
> +, pydsdl
> +, pytestCheckHook

Not needed as no tests run.
