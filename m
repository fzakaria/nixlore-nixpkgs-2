From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: add networking.includeFQDNAndHostnameEntries
Date: Fri, 01 Oct 2021 14:07:59 +0000
Message-ID: <140153.rc720279264@nixpkgs.nixlore.dev>
In-Reply-To: <140153.patch.431ff2cdcd54@nixpkgs.nixlore.dev>
References: <140153@nixpkgs.nixlore.dev> <140153.patch.431ff2cdcd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153#discussion_r720279264
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -32,6 +32,22 @@ in
> [...]
> +        mapping FQDN and hostname to 127.0.0.2 and optionally ::1 if
> +        IPv6 is enabled.
> +
> +        Setting this to false prevents DNS entries from being
> +        overridden (when FQDN should resolve to the public IP address
> +        instead of 127.0.0.1)
> +
> +        Useful for e.g. `services.zookeeper`.

Maybe include this note in the zookeeper options, and not here?
