From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Fri, 25 Nov 2022 15:51:19 +0000
Message-ID: <202698.rc1032567452@nixpkgs.nixlore.dev>
In-Reply-To: <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev> <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#discussion_r1032567452
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, buildGoPackage, fetchurl, sqlite }:
> +
> +buildGoPackage rec {
> +  pname = "honk";
> +  version = "0.9.8";
> +
> +  goPackagePath = "humungus.tedunangst.com/r/honk";
> +

```suggestion
```
Not needed with buildGoModule
