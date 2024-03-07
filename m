From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Thu, 07 Mar 2024 20:56:25 +0000
Message-ID: <260962.rc1516811983@nixpkgs.nixlore.dev>
In-Reply-To: <260962.rc1359291391@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.rc1359291391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1516811983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,193 @@
> [...]
> +          type = bool;
> +        };
> +        username = mkOption {
> +          default = null;
> +          description = mdDoc "Username for this DDNS provider.";
> +          type = nullOr str;
> +        };
> +        password = mkOption {

Can we educate people on this?
