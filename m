From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 15:15:45 +0000
Message-ID: <177578.rc901783764@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901783764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,71 @@
> [...]
> +, stdenv
> +}:
> +
> +# This can be used to recreate deps.nix. This entails doing things that are not permitted
> +# with a sandboxed Nix build, so instead of building the deps.nix directly, it builds a
> +# script that can be run to generate it.  Thus, to use this derivation, simply do:
> +#
> +# $ nix run <path-to-nixpkgs>#godot-mono.make-deps [outdir]

```suggestion
# $ nix --extra-experimental-features nix-command run <path-to-nixpkgs>#godot-mono.make-deps [outdir]
```
