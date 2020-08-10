From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Mon, 10 Aug 2020 00:48:59 +0000
Message-ID: <94917.rc467650673@nixpkgs.nixlore.dev>
In-Reply-To: <94917.rc467648919@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev> <94917.rc467648919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#discussion_r467650673
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
> @@ -0,0 +1,169 @@
> [...]
> +          Useful to merge a file which is better kept out of the Nix store
> +          because it contains sensible data like <link linkend="opt-services.biboumi.settings">settings.password</link>.
> +        '';
> +        default = "/dev/null";
> +        example = "/run/keys/biboumi.cfg";
> +      };
> +
> +      openFirewall = mkDisableOption "opening of the identd port in the firewall";

@Infinisil I've changed it.
