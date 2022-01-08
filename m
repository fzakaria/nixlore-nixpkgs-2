From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BaGet package and service
Date: Sat, 08 Jan 2022 17:13:22 +0000
Message-ID: <154013.rc780687280@nixpkgs.nixlore.dev>
In-Reply-To: <154013.rc780686661@nixpkgs.nixlore.dev>
References: <154013@nixpkgs.nixlore.dev> <154013.rc780686661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154013#discussion_r780687280
X-GitHub-Login: abbradar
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

Yeah, this is an upstream configuration -- I don't remember exactly, but I think I set only options that BaGet requires on launch, and took them from documentation or an example config file.
