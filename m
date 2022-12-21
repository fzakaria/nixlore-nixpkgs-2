From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 21 Dec 2022 22:20:40 +0000
Message-ID: <207115.rc1054886178@nixpkgs.nixlore.dev>
In-Reply-To: <207115.r1226811774@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.r1226811774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1054886178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ipa.nix b/nixos/modules/config/ipa.nix
> @@ -0,0 +1,241 @@
> [...]
> +        assertion = !krb5.enable;
> +        message = "krb5 must be disabled through `krb5.enable` for FreeIPA integration to work.";
> +      }
> +      {
> +        assertion = !ldap.enable;
> +        message = "ldap must be disabled through `users.ldap.enable` for FreeIPA integration to work.";
> +      }
> +    ];

Just turn them on automatically in config
