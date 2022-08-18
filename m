From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xdg/xdg-open: init
Date: Thu, 18 Aug 2022 14:59:59 +0000
Message-ID: <187293.rc949254164@nixpkgs.nixlore.dev>
In-Reply-To: <187293.patch.2106a5838072@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev> <187293.patch.2106a5838072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293#discussion_r949254164
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/xdg-open.nix b/nixos/modules/config/xdg/xdg-open.nix
> @@ -0,0 +1,44 @@
> [...]
> +    implementation = lib.mkOption {
> +      description = "Which implementation to use";
> +      type = lib.types.enum (builtins.attrNames implementations);
> +      # This makes the most sense as a default for NixOS
> +      # due to https://github.com/NixOS/nixpkgs/issues/160923
> +      default = "xdg-open-with-portal";
> +    };
> +    # TODO:

- [ ] FIXME: needs meta added
