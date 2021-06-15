From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Tue, 15 Jun 2021 02:47:22 +0000
Message-ID: <126785.rc651407957@nixpkgs.nixlore.dev>
In-Reply-To: <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev> <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#discussion_r651407957
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ucarp.nix b/nixos/modules/services/networking/ucarp.nix
> @@ -0,0 +1,166 @@
> [...]
> +    srcIp = mkOption {
> +      type = types.str;
> +      description = "Source (real) IP address of this host";
> +    };
> +
> +    vhId = mkOption {
> +      type = types.ints.between 1 255;
> +      description = "Virtual IP identifier (1-255)";

The "(1-255)" is redundant because documentation will render that in the type description.
