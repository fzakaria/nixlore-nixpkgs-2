From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Mon, 13 Mar 2023 21:04:53 +0000
Message-ID: <207115.rc1134614967@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1134614967
X-GitHub-Login: bjornfor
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

Likely typo: opanldap -> openldap.
