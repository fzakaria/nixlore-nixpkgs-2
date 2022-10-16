From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duckdns: init
Date: Sun, 16 Oct 2022 23:34:13 +0000
Message-ID: <196297.rc996525215@nixpkgs.nixlore.dev>
In-Reply-To: <196297.patch.a4849b2b2d0b@nixpkgs.nixlore.dev>
References: <196297@nixpkgs.nixlore.dev> <196297.patch.a4849b2b2d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196297#discussion_r996525215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +      timer = mkOption {
> +        type = types.str;
> +        default = "*:0/5";
> +        description = lib.mdDoc ''
> +          How often to run the DuckDNS update.
> +          Formatted calendar event expressions (systemd.time(7)).
> +          The default is 5m.

5m is quite excessive.
