From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Wed, 12 Jul 2023 01:56:58 +0000
Message-ID: <242952.rc1260469878@nixpkgs.nixlore.dev>
In-Reply-To: <242952.patch.4df9ed01d3ba@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.patch.4df9ed01d3ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1260469878
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmdstanpy/default.nix b/pkgs/development/python-modules/cmdstanpy/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "test_compile_force"
> +  ];
> +
> +  pythonImportsCheck = [ "cmdstanpy" ];
> +
> +  meta = with lib; {
> +    homepage = "https://facebook.github.io/prophet/";
> +    description = "A lightweight interface to Stan for Python users";

```suggestion
    description = "A lightweight interface to Stan for Python users";
    changelog = "https://github.com/stan-dev/cmdstanpy/releases/tag/${src.rev}";
```
Would you please add the changelog to the meta?
It is useful for future updates.
