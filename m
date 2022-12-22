From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 22 Dec 2022 03:29:36 +0000
Message-ID: <207115.rc1055053882@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1054886178@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1054886178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1055053882
X-GitHub-Login: s1341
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

I left the two 'negative' assertions for `krb5` and `ldap`.
