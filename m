From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Fri, 29 Dec 2023 01:55:25 +0000
Message-ID: <260962.rc1437946873@nixpkgs.nixlore.dev>
In-Reply-To: <260962.rc1427392775@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.rc1427392775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1437946873
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,205 @@
> [...]
> +      };
> +    in
> +    {
> +      enable = mkEnableOption (mdDoc ''
> +        synchronise your machine's IP address with a dynamic DNS provider using inadyn
> +      '');
> +      interval = mkOption {
> +        default = "*-*-* *:*:00";

This is the upstream default (when running as a daemon, at least) https://man.archlinux.org/man/inadyn.conf.5
