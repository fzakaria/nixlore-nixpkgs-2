From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfel: init at 1.3.2
Date: Wed, 28 Dec 2022 17:57:16 +0000
Message-ID: <170976.rc1058510465@nixpkgs.nixlore.dev>
In-Reply-To: <170976@nixpkgs.nixlore.dev>
References: <170976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170976#discussion_r1058510465
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xfel.nix b/nixos/modules/programs/xfel.nix
> @@ -0,0 +1,27 @@
> [...]
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Installs xfel and configures udev rules for the on-chip
> +        bootloader. Grants access to users in the "felusers" group.
> +      '';
> +    };

Not sure, but I think a `users` option would make sense here.
