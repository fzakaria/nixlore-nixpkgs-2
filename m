From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.genson: init at 1.2.2
Date: Fri, 16 Jun 2023 14:47:32 +0000
Message-ID: <237775.rc1232352709@nixpkgs.nixlore.dev>
In-Reply-To: <237775.rc1229904358@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev> <237775.rc1229904358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775#discussion_r1232352709
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, jsonschema
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "genson";
> +  version = "1.2.2";
> +  format = "setuptools";

Good catch, fixed that
