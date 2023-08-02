From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Wed, 02 Aug 2023 23:39:19 +0000
Message-ID: <245670.rc1282506399@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1282020651@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1282020651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1282506399
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbqa/default.nix b/pkgs/development/python-modules/nbqa/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, pythonAtLeast
> +, pythonOlder
> +, pyupgrade
> +, ruff
> +, tokenize-rt
> +, tomli
> +}:
> +buildPythonPackage rec {

OK, then would you please prefix your commit message and PR title with `python310Packages`?
