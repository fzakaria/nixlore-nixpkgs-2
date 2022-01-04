From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 12:05:06 +0000
Message-ID: <153211.rc778031056@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc777499438@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc777499438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778031056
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

Now it's

```
      specialArgs:    An attribute set of module arguments. Unlike
                      `config._module.args`, these are available for use in
                      `imports`.
                      `config._module.args` should be preferred when possible.
```
