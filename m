From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Mon, 03 Jul 2023 13:53:24 +0000
Message-ID: <240982.rc1250927690@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249391260@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249391260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1250927690
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +    instance = "default";
> +    framework = "netfilter";
> +    global.pool6 = "64:ff9b::/96";
> +  };
> +  defaultSiit = {
> +    instance = "default";
> +    framework = "netfilter";
> +  };

Done.
