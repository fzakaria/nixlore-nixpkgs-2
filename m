From: "Anillc" <Anillc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frr: support rpki
Date: Mon, 09 May 2022 15:34:25 +0000
Message-ID: <172122.rc868149473@nixpkgs.nixlore.dev>
In-Reply-To: <172122.rc867917335@nixpkgs.nixlore.dev>
References: <172122@nixpkgs.nixlore.dev> <172122.rc867917335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172122#discussion_r868149473
X-GitHub-Login: Anillc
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

The options have uncertain number of parameters. Maybe it's better to pass list of string or string directly?
