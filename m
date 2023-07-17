From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add authKeyFile option
Date: Mon, 17 Jul 2023 16:52:50 +0000
Message-ID: <242703.rc1265645995@nixpkgs.nixlore.dev>
In-Reply-To: <242703.rc1261130670@nixpkgs.nixlore.dev>
References: <242703@nixpkgs.nixlore.dev> <242703.rc1261130670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242703#discussion_r1265645995
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -49,6 +49,15 @@ in {
>          When set to `server` or `both`, IP forwarding will be enabled.
>        '';
>      };
> +
> +    authKeyFile = mkOption {
> +      type = with types; nullOr path;

done
