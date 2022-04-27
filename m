From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 3.12.0 -> 3.13.0
Date: Wed, 27 Apr 2022 14:12:28 +0000
Message-ID: <170587.rc859851457@nixpkgs.nixlore.dev>
In-Reply-To: <170587.rc859849019@nixpkgs.nixlore.dev>
References: <170587@nixpkgs.nixlore.dev> <170587.rc859849019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170587#discussion_r859851457
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -62,3 +62,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> +### Troubleshooting
> +# Here's an example application using Prisma with Nix: https://github.com/pimeys/nix-prisma-example
> +# At example's `flake.nix` shellHook, notice the requirement of defining environment variables for prisma, it's values will show on `prisma --version`.
> +# Read the example's README: https://github.com/pimeys/nix-prisma-example/blob/main/README.md
> +# Prisma requires 2 packages, `prisma-engines` and `nodePackages.prisma`, to be at *exact* same versions.
> +# Certify at `package.json` that dependencies "@prisma/client" and "prisma" are equal, meaning no caret (`^`) in version.
> +# Configure NPM to use exact version: `npm config set save-exact=true`
> +# Delete `package-lock.json`, delete `node_modules` directory and run `npm install`.

Lol I'm not a native speaker... :D

But... folder as a term here comes from the GUI systems, such as Windows or macOS. Directory is the name in a context of the filesystem.
