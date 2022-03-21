From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 17:32:39 +0000
Message-ID: <164943.rc831373021@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc831183430@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc831183430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r831373021
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,366 @@
> [...]
> +      description = ''
> +        The systemd package to use for initrd.
> +      '';
> +    };
> +
> +    objects = mkOption {
> +      description = "List of objects to include in the initrd, and their symlinks";
> +      example = ''

should be a `literalExpression` as it is written now (`literalExample` is deprecated)
