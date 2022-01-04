From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 12:09:47 +0000
Message-ID: <153211.rc778033553@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc777499438@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc777499438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778033553
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    A minimal module list improves NixOS evaluation performance and allows
> +    modules to be independently usable, supporting new use cases.
> +
> +    Parameters:
> +
> +      modules:        A list of modules that constitute the configuration.
> +
> +      specialArgs:    An attribute set of module arguments. Unlike

> `config._module.args` should be preferred when possible.

Doing more in from inside the modules is good I suppose and I think maybe it could be typed this way as well.

What would @Infinisil, who I believe came up with this recommendation, tell the reader?
