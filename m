From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 23 May 2023 03:54:50 +0000
Message-ID: <227333.rc1201484790@nixpkgs.nixlore.dev>
In-Reply-To: <227333.rc1195071539@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.rc1195071539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1201484790
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-wsgi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-wsgi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, opentelemetry-test-utils
> +, opentelemetry-util-http
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "opentelemetry-instrumentation-wsgi";
> +  version = "0.38b0";

No. These instrumentation packages are all in beta: https://pypi.org/project/opentelemetry-instrumentation-wsgi/#history
