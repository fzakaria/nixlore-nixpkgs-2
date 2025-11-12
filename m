From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/top-level: maintenance
Date: Wed, 12 Nov 2025 13:02:05 +0000
Message-ID: <199595.rc2518225918@nixpkgs.nixlore.dev>
In-Reply-To: <199595.patch.9299483604fa@nixpkgs.nixlore.dev>
References: <199595@nixpkgs.nixlore.dev> <199595.patch.9299483604fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199595#discussion_r2518225918
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -276,6 +205,24 @@ in
>        '';
>      };
>  
> +    system.systemBuilderCommands = mkOption {

Why do we have both this and `system.extraSystemBuilderCmds` ? they seem to do the exact same?
