From: "fwc" <fwc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Wed, 14 Jun 2023 16:51:40 +0000
Message-ID: <237770.rc1229913325@nixpkgs.nixlore.dev>
In-Reply-To: <237770.rc1229861923@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.rc1229861923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1229913325
X-GitHub-Login: fwc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enochecker_core/default.nix b/pkgs/development/python-modules/enochecker_core/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, fetchPypi
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "enochecker_core";
> +  version = "0.10.0";
> +

done.
