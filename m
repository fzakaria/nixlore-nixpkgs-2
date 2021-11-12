From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add knob to synergy-client service for client side tls support
Date: Fri, 12 Nov 2021 22:27:50 +0000
Message-ID: <145685.rc748620338@nixpkgs.nixlore.dev>
In-Reply-To: <145685.patch.5f8ecf282362@nixpkgs.nixlore.dev>
References: <145685@nixpkgs.nixlore.dev> <145685.patch.5f8ecf282362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145685#discussion_r748620338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
> @@ -42,6 +42,13 @@ in
>            type = types.bool;
>            description = "Whether the Synergy client should be started automatically.";
>          };
> +        tls = {
> +          enable = mkOption {
> +            type = types.bool;
> +            default = false;

Wouldn't we want to activate that by default?
