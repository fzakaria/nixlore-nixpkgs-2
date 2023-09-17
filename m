From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-helper: fix cargo hash
Date: Sun, 17 Sep 2023 14:20:39 +0000
Message-ID: <255651.rc1328100139@nixpkgs.nixlore.dev>
In-Reply-To: <255651.patch.d86fa13fc54e@nixpkgs.nixlore.dev>
References: <255651@nixpkgs.nixlore.dev> <255651.patch.d86fa13fc54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255651#discussion_r1328100139
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-helper/default.nix b/pkgs/tools/graphics/vulkan-helper/default.nix
> @@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-usbYNalA0r09LXR6eV2e/T1eMNV4LnhzYLzPJQ6XNKQ=";
>    };
>  
> -  cargoSha256 = "sha256-s5QytuNhjZQhIDJtpeAW3J4op1t4nC+xD2i7Zf5mzfw=";
> +  cargoSha256 = "sha256-fgB0vlbOhzGV1Sj180GCuTGZlVpAUlBUMAfsrG2FiuA=";

```suggestion
  cargoHash = "sha256-fgB0vlbOhzGV1Sj180GCuTGZlVpAUlBUMAfsrG2FiuA=";
```
