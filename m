From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add PAT support
Date: Tue, 19 Jul 2022 10:48:24 +0000
Message-ID: <181823.rc924347948@nixpkgs.nixlore.dev>
In-Reply-To: <181823.patch.68a101f5d266@nixpkgs.nixlore.dev>
References: <181823@nixpkgs.nixlore.dev> <181823.patch.68a101f5d266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181823#discussion_r924347948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -338,7 +338,7 @@
>    ./services/continuous-integration/hail.nix
>    ./services/continuous-integration/hercules-ci-agent/default.nix
>    ./services/continuous-integration/hydra/default.nix
> -  ./services/continuous-integration/github-runner.nix
> +  ./services/continuous-integration/github-runner/default.nix

default.nix can be dropped
