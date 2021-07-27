From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luddite: init at 1.0.2
Date: Tue, 27 Jul 2021 11:36:18 +0000
Message-ID: <131182.rc677364709@nixpkgs.nixlore.dev>
In-Reply-To: <131182.rc676179871@nixpkgs.nixlore.dev>
References: <131182@nixpkgs.nixlore.dev> <131182.rc676179871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131182#discussion_r677364709
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luddite/default.nix b/pkgs/development/python-modules/luddite/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pytest-cov
> +, pytest-socket
> +, pytest-mock
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "luddite";
> +  version = "1.0.1";

The upstream maintainer has released a v1.0.2 with the necessary patches. The version is now stable again
