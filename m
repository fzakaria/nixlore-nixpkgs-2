From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 16 May 2023 12:09:36 +0000
Message-ID: <227333.rc1195066857@nixpkgs.nixlore.dev>
In-Reply-To: <227333.patch.fe3877185b41@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.patch.fe3877185b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1195066857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-util-http/default.nix b/pkgs/development/python-modules/opentelemetry-util-http/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, opentelemetry-semantic-conventions
> +, opentelemetry-test-utils
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "opentelemetry-util-http";
> +  version = "0.38b0";

Is this a beta release? Can we use a none beta release?
