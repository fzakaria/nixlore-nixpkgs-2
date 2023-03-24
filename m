From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: add options, harden service
Date: Fri, 24 Mar 2023 17:06:00 +0000
Message-ID: <216642.rc1147854208@nixpkgs.nixlore.dev>
In-Reply-To: <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev> <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642#discussion_r1147854208
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -115,18 +144,18 @@ let
> [...]
> -      description = lib.mdDoc "Client name:client's public DH in base64, for authentication type 1.";
> +      description = lib.mdDoc "Client name:client's public DH in base64.";
>        default = null;
>      };
>      i2cp.leaseSetClient.psk.nnn = mkOption {
>        type = with types; nullOr str;
> -      description = lib.mdDoc "Client name:client's PSK in base64, for authentication type 2.";
> +      description = lib.mdDoc "Client name:client's PSK in base64.";

Don't remove clarifications from descriptions (unless of course they're invalid)
