From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.autoUpgrade: add boot option
Date: Fri, 29 Jul 2022 06:22:50 +0000
Message-ID: <183307.rc932905822@nixpkgs.nixlore.dev>
In-Reply-To: <183307.rc932210861@nixpkgs.nixlore.dev>
References: <183307@nixpkgs.nixlore.dev> <183307.rc932210861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183307#discussion_r932905822
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -21,6 +21,17 @@ in {
>          '';
>        };
>  
> +      target = mkOption {
> +        type = types.str;

Ok done :)
