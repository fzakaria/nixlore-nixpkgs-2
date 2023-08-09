From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: corepack wrappers package
Date: Wed, 09 Aug 2023 11:40:15 +0000
Message-ID: <244646.rc1288353577@nixpkgs.nixlore.dev>
In-Reply-To: <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
References: <244646@nixpkgs.nixlore.dev> <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244646#discussion_r1288353577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/corepack.nix b/pkgs/development/web/nodejs/corepack.nix
> @@ -0,0 +1,28 @@
> [...]
> +    corepack enable --install-directory $out/bin
> +    # Also wrap npm
> +    corepack enable --install-directory $out/bin npm
> +  '';
> +
> +  meta = {
> +    description = "Wrappers for npm, pnpm and yarn via nodejs's corepack";
> +    homepage = "https://nodejs.org";

```suggestion
    homepage = "https://nodejs.org/api/corepack.html";
```
