From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:21:52 +0000
Message-ID: <224881.rc1257500871@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257500871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-adminlte.nix b/nixos/modules/services/web-apps/pihole-adminlte.nix
> @@ -0,0 +1,127 @@
> [...]
> +      default = "pi.hole";
> +    };
> +    package = mkPackageOptionMD pkgs "pihole-adminlte" {};
> +    dnsServers = mkOption {
> +      type = types.str;
> +      description = mdDoc ''
> +      DNS providers list.
> +      The default value is extracted from the pihole installation script.

```suggestion
        DNS providers list.
        The default value is extracted from the pihole installation script.
```
