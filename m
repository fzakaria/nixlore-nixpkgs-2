From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.4.1
Date: Thu, 16 Feb 2023 22:41:57 +0000
Message-ID: <216037.rc1109096790@nixpkgs.nixlore.dev>
In-Reply-To: <216037.rc1109013017@nixpkgs.nixlore.dev>
References: <216037@nixpkgs.nixlore.dev> <216037.rc1109013017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216037#discussion_r1109096790
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, sqlite
> +, fetchYarnDeps
> +, python3
> +}:
> +
> +let
> +  pin = lib.importJSON ./pin.json;
> +in

I guess it is for the commodity of the ```update.sh``` script!
