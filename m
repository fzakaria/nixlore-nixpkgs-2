From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 06:00:28 +0000
Message-ID: <138080.rc713615090@nixpkgs.nixlore.dev>
In-Reply-To: <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713615090
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -0,0 +1,121 @@
> [...]
> +    patchSrc = fetchFromGitHub {
> +      owner = "abathur";
> +      repo = "nix-py-dev-oil";
> +      rev = "v0.8.12";
> +      hash = "sha256-/EvwxL201lGsioL0lIhzM8VTghe6FuVbc3PBJgY8c8E=";
> +    };
> +    patches = [
> +      "${patchSrc}/0001-add_setup_py.patch"

I just noticed that the version is out of sync.
https://github.com/abathur/nix-py-dev-oil/blob/main/0001-add_setup_py.patch#L33
it probably doesn't matter though.
