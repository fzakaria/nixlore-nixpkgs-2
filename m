From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stashy: init at 0.7
Date: Fri, 29 Oct 2021 10:08:54 +0000
Message-ID: <141738.rc739107227@nixpkgs.nixlore.dev>
In-Reply-To: <141738.patch.08257057bada@nixpkgs.nixlore.dev>
References: <141738@nixpkgs.nixlore.dev> <141738.patch.08257057bada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141738#discussion_r739107227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stashy/default.nix b/pkgs/development/python-modules/stashy/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, isPy27
> +, requests
> + }:
> +
> +buildPythonPackage rec {
> +  pname = "stashy";
> +  version = "0.7";
> +  disabled = isPy27;

Please use pythonOlder instead.
