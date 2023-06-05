From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious: add automaticRestart option
Date: Mon, 05 Jun 2023 13:19:05 +0000
Message-ID: <236025.rc1218063912@nixpkgs.nixlore.dev>
In-Reply-To: <236025.rc1218062102@nixpkgs.nixlore.dev>
References: <236025@nixpkgs.nixlore.dev> <236025.rc1218062102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236025#discussion_r1218063912
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -155,6 +159,27 @@ in
>        description = lib.mdDoc "The Invidious package to use.";
>      };
>  
> +    automaticRestart = {
> +      enable = lib.mkOption {
> +        type = types.bool;
> +        default = false;

Yes indeed. I changed the default value to `true`.
