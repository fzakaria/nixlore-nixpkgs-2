From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Recursive type deprecation
Date: Wed, 30 Sep 2020 01:58:04 +0000
Message-ID: <99132.rc497200756@nixpkgs.nixlore.dev>
In-Reply-To: <99132.patch.8b957e3b301d@nixpkgs.nixlore.dev>
References: <99132@nixpkgs.nixlore.dev> <99132.patch.8b957e3b301d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132#discussion_r497200756
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/type-deprecation.nix b/lib/tests/modules/type-deprecation.nix
> @@ -0,0 +1,39 @@
> +{ lib, ... }: {
> +
> +  options.simple = lib.mkOption {
> +    type = lib.mkOptionType {
> +      name = "simple";
> +      deprecationMessage = "simple shall not be used!";

I prefer kind messages (doesn't read like yelling) even in tests, `simple shall not be used.`
