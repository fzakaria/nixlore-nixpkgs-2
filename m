From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Thu, 27 Apr 2023 12:17:33 +0000
Message-ID: <227916.rc1179063957@nixpkgs.nixlore.dev>
In-Reply-To: <227916.patch.87ccd1a47b95@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev> <227916.patch.87ccd1a47b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1179063957
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -0,0 +1,121 @@
> [...]
> +            type = types.str;
> +            description = mdDoc "The public URL of the server, for password reset links.";
> +            default = "http://localhost";
> +          };
> +
> +          ldap_base_dn = mkOption {
> +            type = types.str;
> +            description = mdDoc "Base DN for LDAP";

Missing a trailing period. In a few other places as well.
