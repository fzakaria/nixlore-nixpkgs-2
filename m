From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mashumaro: init at 3.8.1
Date: Wed, 28 Jun 2023 13:30:02 +0000
Message-ID: <240234.rc1245215742@nixpkgs.nixlore.dev>
In-Reply-To: <240234.rc1244678800@nixpkgs.nixlore.dev>
References: <240234@nixpkgs.nixlore.dev> <240234.rc1244678800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240234#discussion_r1245215742
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, pendulum
> +, pytest-mock
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mashumaro";
> +  version = "3.8.1";
> +  format = "pyproject";

Certainly, there is a fallback, and this behavior is specified in the PEP, so it seems stable.
I do not have the material to convince you of this, as I do not have enough experience.

@mweinelt seemed to think we should use setuptools, so maybe he can give us his opinion.
https://github.com/nix-community/nix-init/issues/119
