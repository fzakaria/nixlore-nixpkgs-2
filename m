From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Sat, 29 Apr 2023 16:33:17 +0000
Message-ID: <227916.rc1181100084@nixpkgs.nixlore.dev>
In-Reply-To: <227916.rc1181097730@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev> <227916.rc1181097730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1181100084
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    inherit (nixosTests) lldap;
> +  };
> +
> +  meta = with lib; {
> +    description = "A lightweight authentication server that provides an opinionated, simplified LDAP interface for authentication";
> +    homepage = "https://github.com/lldap/lldap";
> +    changelog = "https://github.com/lldap/lldap/blob/v${version}/CHANGELOG.md";
> +    license = licenses.gpl3Plus;

Oh! Thank you! I think I get it now :)

@RaitoBezarius can you share why you think it should be `gpl3Plus` instead?
Ref https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1175169583
