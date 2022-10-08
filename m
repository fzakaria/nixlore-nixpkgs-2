From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 389-ds-base: 2.0.7 -> 2.3.0
Date: Sat, 08 Oct 2022 15:36:49 +0000
Message-ID: <195096.rc990655583@nixpkgs.nixlore.dev>
In-Reply-To: <195096@nixpkgs.nixlore.dev>
References: <195096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195096#discussion_r990655583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/389-directory-server/default.nix b/pkgs/servers/389-directory-server/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +      "--with-db-lib=${db.out}/lib"
> +    ] ++ lib.optionals withNetSnmp [
> +      "--with-netsnmp-inc=${net-snmp.dev}/include"
> +      "--with-netsnmp-lib=${net-snmp.lib}/lib"
> +    ];
> +
> +  meta = with lib; {
> +    description = "An enterprise-class LDAP server for Linux developed by Red Hat as part of the community-supported Fedora Project";

```suggestion
    description = "Enterprise-class LDAP server";
```
