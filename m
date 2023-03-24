From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: add options, harden service
Date: Fri, 24 Mar 2023 17:04:53 +0000
Message-ID: <216642.rc1147853262@nixpkgs.nixlore.dev>
In-Reply-To: <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev> <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642#discussion_r1147853262
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -91,22 +117,25 @@ let
>      };
>      explicitPeers = mkOption {
>        type = with types; nullOr str;
> -      description = lib.mdDoc "List of comma-separated b64 addresses of peers to use.";
> +      description = lib.mdDoc "List of b64 addresses of peers to use.";

Don't remove clarifications from descriptions (unless of course they're invalid)
