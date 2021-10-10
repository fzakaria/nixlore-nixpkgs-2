From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: init at 0.12.7
Date: Sun, 10 Oct 2021 18:56:13 +0000
Message-ID: <138474.rc725682313@nixpkgs.nixlore.dev>
In-Reply-To: <138474.rc722167059@nixpkgs.nixlore.dev>
References: <138474@nixpkgs.nixlore.dev> <138474.rc722167059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138474#discussion_r725682313
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, psutil
> +, python
> +, python-dateutil
> +, pyyaml
> +, requests
> +, sentry-sdk
> +, shortuuid
> +, subprocess32 ? null

Done in https://github.com/NixOS/nixpkgs/pull/138474/commits/0d192de16239787519152fd2390f0e070dc6395c.
