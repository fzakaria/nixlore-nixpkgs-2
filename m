From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 13 Jul 2023 21:46:58 +0000
Message-ID: <243169.rc1263081374@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1263069529@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1263069529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1263081374
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
> @@ -1,84 +1,83 @@
> [...]
> +      The option `krb5.config' has been removed. Use `krb5.settings' for
> +      structured configuration or `krb5.extraConfig' for plain-text
> +      configuration.
> +    '')
> +    (mkRemovedOptionModuleVeryOld "defaultRealm" "libdefaults.default_realm")
> +    (mkRemovedOptionModuleVeryOld "domainRealm" "domain_realm")
> +    (mkRemovedOptionModuleVeryOld "kdc" "realms.*.kdc")
> +    (mkRemovedOptionModuleVeryOld "kerberosAdminServer" "realms.*.admin_server")

Yeah, good point.
