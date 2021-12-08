From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dave: init
Date: Wed, 08 Dec 2021 23:19:15 +0000
Message-ID: <149102.rc765317859@nixpkgs.nixlore.dev>
In-Reply-To: <149102.patch.6a07fe2f2935@nixpkgs.nixlore.dev>
References: <149102@nixpkgs.nixlore.dev> <149102.patch.6a07fe2f2935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149102#discussion_r765317859
X-GitHub-Login: aanderse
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

Sorry missed this originally. We have an official policy to set the default value to `false` for **every** service except `openssh`.
