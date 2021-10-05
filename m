From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: init at 0.12.7
Date: Tue, 05 Oct 2021 21:42:45 +0000
Message-ID: <138474.rc722728864@nixpkgs.nixlore.dev>
In-Reply-To: <138474.rc722166294@nixpkgs.nixlore.dev>
References: <138474@nixpkgs.nixlore.dev> <138474.rc722166294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138474#discussion_r722728864
X-GitHub-Login: samuela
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

Do you mean no longer supported by NixOS or no longer supported by wandb?
