From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:44:40 +0000
Message-ID: <241537.rc1257391517@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.2132e272405d@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.2132e272405d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257391517
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverfiles/default.nix b/pkgs/development/python-modules/serverfiles/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "serverfiles" ];
> +

Please add `unittestCheckHook` to `nativeCheckInputs` to enable checkPhase.
