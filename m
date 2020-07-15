From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Wed, 15 Jul 2020 13:33:01 +0000
Message-ID: <90061.rc455054200@nixpkgs.nixlore.dev>
In-Reply-To: <90061.rc454643628@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.rc454643628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r455054200
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, stdenv
> +, buildPackages
> +, fetchurl
> +, gmp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "spigot-20200101";

```suggestion
  version = "20200101";
  pname = "spigot-${version}";
```
Maybe even simpler to bump?
