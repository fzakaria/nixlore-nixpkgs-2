From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frr: support rpki
Date: Mon, 09 May 2022 11:37:59 +0000
Message-ID: <172122.rc867917335@nixpkgs.nixlore.dev>
In-Reply-To: <172122.patch.6958412083e6@nixpkgs.nixlore.dev>
References: <172122@nixpkgs.nixlore.dev> <172122.patch.6958412083e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172122#discussion_r867917335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -106,6 +106,14 @@ let
>            TCP Port to bind to for the VTY interface.
>          '';
>        };
> +
> +      extraOptions = mkOption {
> +          type = types.str;

This should be an attr of strings to easily supply multiple options.
