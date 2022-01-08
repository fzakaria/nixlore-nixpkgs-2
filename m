From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BaGet package and service
Date: Sat, 08 Jan 2022 17:06:31 +0000
Message-ID: <154013.rc780686661@nixpkgs.nixlore.dev>
In-Reply-To: <154013.patch.74a88c4961fa@nixpkgs.nixlore.dev>
References: <154013@nixpkgs.nixlore.dev> <154013.patch.74a88c4961fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154013#discussion_r780686661
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baget.nix b/nixos/modules/services/web-apps/baget.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +with lib;
> +
> +let
> +
> +  cfg = config.services.baget;
> +
> +  defaultConfig = {

might be good to have this as the descriptive default for `extraConfig`, perhaps with a not that user configuration will be merged into this instead of replacing it. is this the upstream default config, implicit or otherwise?
