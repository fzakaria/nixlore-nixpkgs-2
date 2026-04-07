From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Tue, 07 Apr 2026 04:04:13 +0000
Message-ID: <216025.rc3042796414@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#discussion_r3042796414
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -219,6 +219,10 @@ in
>        # If networkmanager is enabled, ask it to interface with resolved.
>        networking.networkmanager.dns = "systemd-resolved";
>  
> +      # Since we explicitly provide a resolv.conf, disable resolvconf
> +      networking.resolvconf.enable = false;

ah, disregard my previous comment
