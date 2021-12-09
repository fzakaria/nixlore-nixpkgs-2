From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dave: init
Date: Thu, 09 Dec 2021 17:38:25 +0000
Message-ID: <149102.rc766014116@nixpkgs.nixlore.dev>
In-Reply-To: <149102.rc765317859@nixpkgs.nixlore.dev>
References: <149102@nixpkgs.nixlore.dev> <149102.rc765317859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149102#discussion_r766014116
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/dave.nix b/nixos/modules/services/network-filesystems/dave.nix
> @@ -0,0 +1,159 @@
> [...]
> +          ensuring the user exists before the dave service starts.
> +        </para></note>
> +      '';
> +    };
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;

 #149889
