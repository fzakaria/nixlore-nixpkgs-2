From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dwdwfsapi: init at 1.0.3
Date: Sun, 21 Mar 2021 16:39:40 +0000
Message-ID: <117121.rc598305638@nixpkgs.nixlore.dev>
In-Reply-To: <117121.patch.b96a0d045a97@nixpkgs.nixlore.dev>
References: <117121@nixpkgs.nixlore.dev> <117121.patch.b96a0d045a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117121#discussion_r598305638
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, ciso8601
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dwdwfsapi";
> +  version = "1.0.3";
> +
> +  disabled = pythonOlder "3.6";

We don't support anything older than that anyway, so we can safely drop that.
