From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Tue, 14 Mar 2023 05:27:32 +0000
Message-ID: <207115.rc1134982756@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1134614967@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1134614967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1134982756
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -0,0 +1,258 @@
> [...]
> +
> +        [dbmodules]
> +          ${cfg.realm} = {
> +            db_library = ${pkgs.freeipa}/lib/krb5/plugins/kdb/ipadb.so
> +          }
> +      '';
> +
> +      "opanldap/ldap.conf".source = ldapConf;

Fixed.
