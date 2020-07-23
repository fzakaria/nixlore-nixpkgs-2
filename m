From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: disable hardening by default
Date: Thu, 23 Jul 2020 18:48:36 +0000
Message-ID: <93154.rc459657342@nixpkgs.nixlore.dev>
In-Reply-To: <93154.patch.2679946c858f@nixpkgs.nixlore.dev>
References: <93154@nixpkgs.nixlore.dev> <93154.patch.2679946c858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93154#discussion_r459657342
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -46,7 +46,7 @@
>  
>  # Hardening
>  , graphene-hardened-malloc
> -, useHardenedMalloc ? graphene-hardened-malloc != null && builtins.elem stdenv.system graphene-hardened-malloc.meta.platforms
> +, useHardenedMalloc ? false

```suggestion
# crashes with intel driver
, useHardenedMalloc ? false
```
