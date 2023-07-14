From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Fri, 14 Jul 2023 22:36:26 +0000
Message-ID: <228387.rc1264222003@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1264222003
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -43,34 +41,42 @@ let
> [...]
> -      description = lib.mdDoc ''
> +      description = mdDoc ''
>          Whether users of the `wheel` group must provide a password to
>          run commands as super user via {command}`doas`.
>        '';
>      };
>  
> +    sudoShim = mkOption {

Why is this a submodule instead of just being nested options?
