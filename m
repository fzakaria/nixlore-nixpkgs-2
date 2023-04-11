From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Tue, 11 Apr 2023 07:14:15 +0000
Message-ID: <225274.rc1162392319@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161960257@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161960257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1162392319
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +    '');
> +
> +    package = lib.mkPackageOptionMD pkgs "pufferpanel" { };
> +
> +    extraGroups = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [ ];
> +      example = [ "docker" ];

Changed that to `podman`.

Marking as resolved since GitHub collapses this thread for some reason and it’s easy to miss 🥲
