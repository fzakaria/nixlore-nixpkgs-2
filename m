From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Sun, 07 Aug 2022 15:57:25 +0000
Message-ID: <182382.rc939688578@nixpkgs.nixlore.dev>
In-Reply-To: <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r939688578
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -0,0 +1,281 @@
> [...]
> +        example = "cn=admin,dc=example,dc=org";
> +        description = "The DN of search user";
> +      };
> +
> +      suffix = mkOption {
> +        type = types.str;
> +        example = "dc=example,dc=org";
> +        description = "The DN of the topmost entry in your LDAP directory.";

There is a lot of useful explanations in the Portunus README that users should be made aware of, so I'd suggest refering to that here:
```suggestion
        description = "The DN of the topmost entry in your LDAP directory. Please refer to the Portunus documentation for more information on how this impacts the structure of the LDAP directory.";
```
