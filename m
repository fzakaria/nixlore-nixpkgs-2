From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pydantic-core: init at 2.1.3
Date: Mon, 10 Jul 2023 01:48:40 +0000
Message-ID: <242543.rc1257631435@nixpkgs.nixlore.dev>
In-Reply-To: <242543.rc1257569860@nixpkgs.nixlore.dev>
References: <242543@nixpkgs.nixlore.dev> <242543.rc1257569860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242543#discussion_r1257631435
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, rustPlatform
> +, rustc
> +, typing-extensions
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pydantic-core";
> +  version = "2.1.3";

fixed, thx
