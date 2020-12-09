From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgen: init at 1.33
Date: Wed, 09 Dec 2020 00:46:01 +0000
Message-ID: <106359.rc538918337@nixpkgs.nixlore.dev>
In-Reply-To: <106359.patch.18c386ead118@nixpkgs.nixlore.dev>
References: <106359@nixpkgs.nixlore.dev> <106359.patch.18c386ead118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106359#discussion_r538918337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dgen-sdl/default.nix b/pkgs/misc/emulators/dgen-sdl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, SDL
> +}:
> +
> +let
> +  pname = "dgen-sdl";
> +  version = "1.33";
> +in stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
in stdenv.mkDerivation  rec {
  pname = "dgen-sdl";
  version = "1.33";
```

Please stop doing this.
