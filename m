From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 26 Jul 2020 07:39:17 +0000
Message-ID: <92936.rc460492493@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc460492426@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc460492426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r460492493
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
> @@ -0,0 +1,61 @@
> [...]
> +          The package used for the yubikey-agent daemon.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = {
> +    environment.systemPackages = [ cfg.package ];

I already raised a PR - see my comment above.
