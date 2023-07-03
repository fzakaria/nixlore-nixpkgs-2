From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Mon, 03 Jul 2023 13:56:50 +0000
Message-ID: <240982.rc1250931627@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249394392@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249394392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1250931627
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +        [documentation](https://nicmx.github.io/Jool/en/intro-xlat.html) for
> +        the supported modes of translation and how to configure them.
> +      '';
> +    };
> +
> +    networking.jool.nat64.enable = lib.mkEnableOption (lib.mdDoc "a NAT64 instance of Jool.");
> +    networking.jool.nat64.config = lib.mkOption {
> +      type = configFormat.type;

Done.
