From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 23 May 2023 03:56:54 +0000
Message-ID: <227333.rc1201485675@nixpkgs.nixlore.dev>
In-Reply-To: <227333.rc1195066857@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.rc1195066857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1201485675
X-GitHub-Login: de11n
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

There are only beta releases of this package: https://pypi.org/project/opentelemetry-util-http/#history
