From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.0.5 -> 1.0.6
Date: Tue, 02 Aug 2022 12:19:46 +0000
Message-ID: <184522.rc935512744@nixpkgs.nixlore.dev>
In-Reply-To: <184522.rc935336162@nixpkgs.nixlore.dev>
References: <184522@nixpkgs.nixlore.dev> <184522.rc935336162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184522#discussion_r935512744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -47,6 +47,16 @@ let
> [...]
> +      extraArgs = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = ''
> +          Extra command line arguments passed to kanata.
> +
> +          If the port flag is used, you need to change some network-related
> +          hardening options of this systemd service using lib.mkForce.

> * list hardening options needing to be changed in the description

Thats not really the nixos style.



> * provide an option `port`. if `port` is not `null`, change needed hardening options

that sounds way better.
