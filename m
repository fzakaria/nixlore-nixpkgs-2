From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 10 Jan 2024 21:00:11 +0000
Message-ID: <243169.rc1447962423@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1446668118@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1446668118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1447962423
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +      systemPackages = [ cfg.package ];
> +      etc."krb5.conf".source = format.generate "krb5.conf" cfg.settings;
> +    };
> +  };
> +
> +  meta.maintainers = builtins.attrValues {
> +    inherit (lib.maintainers) dblsaiko h7x4;
> +  };

yes 😔
