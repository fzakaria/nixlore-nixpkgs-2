From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Tue, 07 Feb 2023 09:10:45 +0000
Message-ID: <181013.rc1098378069@nixpkgs.nixlore.dev>
In-Reply-To: <181013.rc1097974307@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.rc1097974307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r1098378069
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,143 @@
> [...]
> +      description = lib.mdDoc ''
> +        Whether to enable the peroxide service.
> +
> +        See [the upstream README](https://github.com/ljanyst/peroxide#user-management) for usage instructions.
> +      '';
> +    };
> +
> +    package = mkOption {

Done.
