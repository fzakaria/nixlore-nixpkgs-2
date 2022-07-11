From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] moltenvk: refactor, update, and fix breakage
Date: Mon, 11 Jul 2022 14:10:38 +0000
Message-ID: <180988.rc917983382@nixpkgs.nixlore.dev>
In-Reply-To: <180988.patch.c92d1a55d368@nixpkgs.nixlore.dev>
References: <180988@nixpkgs.nixlore.dev> <180988.patch.c92d1a55d368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180988#discussion_r917983382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
> @@ -96,100 +83,107 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      -lSPIRV-Tools-opt \
> +      -lspirv-cross-msl \
> +      -lspirv-cross-core \
> +      -lspirv-cross-glsl"
> +
>      pushd MoltenVKShaderConverter
> -      /usr/bin/xcodebuild build \
> +      xcodebuild build \

```suggestion
    xcodebuild build \
```
