From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: init at 0.12.7
Date: Sun, 10 Oct 2021 18:11:24 +0000
Message-ID: <138474.rc725676699@nixpkgs.nixlore.dev>
In-Reply-To: <138474.rc722166294@nixpkgs.nixlore.dev>
References: <138474@nixpkgs.nixlore.dev> <138474.rc722166294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138474#discussion_r725676699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    psutil
> +    python-dateutil
> +    pyyaml
> +    requests
> +    sentry-sdk
> +    shortuuid
> +    yaspin
> +  ] ++ lib.optionals python.isPy2 [ subprocess32 ];

nixpkgs does not accept python2 packages or things that depend on python2 under normal conditions.
