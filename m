From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 01:16:37 +0000
Message-ID: <240982.rc1249064181@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249044872@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249044872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249064181
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +  nat64Conf = configFormat.generate "jool-nat64.conf" cfg.nat64.config;
> +  siitConf  = configFormat.generate "jool-siit.conf" cfg.siit.config;
> +
> +in
> +
> +{
> +  ###### interface
> +

Ahah, how can a comment be legacy?
