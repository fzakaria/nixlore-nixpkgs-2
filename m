From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: corepack wrappers package
Date: Tue, 08 Aug 2023 14:06:27 +0000
Message-ID: <244646.rc1287178362@nixpkgs.nixlore.dev>
In-Reply-To: <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
References: <244646@nixpkgs.nixlore.dev> <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244646#discussion_r1287178362
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/corepack.nix b/pkgs/development/web/nodejs/corepack.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mkdir -p $out/bin
> +    corepack enable --install-directory $out/bin
> +    # Also wrap npm
> +    corepack enable --install-directory $out/bin npm
> +  '';
> +
> +  meta = {
> +    description = "Wrappers for npm, pnpm and yarn via nodejs's corepack";

nit

```suggestion
    description = "Wrappers for npm, pnpm and Yarn via Node.js Corepack";
```

refs: https://github.com/nodejs/node/blob/cc80513551503397e07c46f84e57ea48c342561e/doc/README.md#L87-L89
