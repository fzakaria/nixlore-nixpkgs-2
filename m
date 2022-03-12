From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 12 Mar 2022 12:27:49 +0000
Message-ID: <162624.rc825295058@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825295058
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,227 @@
> [...]
> +
> +    enableLdap = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable LDAP-Authentication for Netbox.
> +        Configuration for this is done through <literal>ldapConfig</literal>.
> +      '';

```suggestion
      description = ''
        Enable LDAP-Authentication for Netbox.
        
        This requires a configuration file being pass through <literal>ldapConfigPath</literal>.
      '';
```
