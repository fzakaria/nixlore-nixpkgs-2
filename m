From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: shellhub-agent: support more options
Date: Sat, 09 Apr 2022 23:11:48 +0000
Message-ID: <167775.rc846689953@nixpkgs.nixlore.dev>
In-Reply-To: <167775.rc846688440@nixpkgs.nixlore.dev>
References: <167775@nixpkgs.nixlore.dev> <167775.rc846688440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167775#discussion_r846689953
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -1,31 +1,39 @@
> [...]
>      services.shellhub-agent = {
>  
> -      enable = mkOption {
> -        type = types.bool;
> -        default = false;
> +      enable = mkEnableOption ''
> +        Whether to enable the ShellHub Agent daemon, which allows
> +        secure remote logins.

thanks; fixed.
