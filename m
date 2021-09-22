From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 05:57:42 +0000
Message-ID: <138080.rc713613975@nixpkgs.nixlore.dev>
In-Reply-To: <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713613975
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -0,0 +1,121 @@
> [...]
> +      repo = "nix-py-dev-oil";
> +      rev = "v0.8.12";
> +      hash = "sha256-/EvwxL201lGsioL0lIhzM8VTghe6FuVbc3PBJgY8c8E=";
> +    };
> +    patches = [
> +      "${patchSrc}/0001-add_setup_py.patch"
> +      "${patchSrc}/0002-add_MANIFEST_in.patch"
> +      "${patchSrc}/0004-disable-internal-py-yajl-for-nix-built.patch"

I was just thinking that since this patch is a one liner, using `substituteInPlace` might make maintenance easier.
Just a thought.
