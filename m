From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] CorsixTH
Date: Thu, 12 Aug 2021 17:05:38 +0000
Message-ID: <124286.rc687929999@nixpkgs.nixlore.dev>
In-Reply-To: <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev> <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286#discussion_r687929999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/corsix-th/level-edit.nix b/pkgs/games/corsix-th/level-edit.nix
> @@ -0,0 +1,38 @@
> +{ baseName ? "corsixth", version ? "trunk", stdenv, lib, githubSource, openjdk11, makeWrapper, ant }:
> +
> +stdenv.mkDerivation rec {
> +  inherit version;
> +
> +  pname = "${baseName}-leveledit";

```suggestion
  pname = "${baseName}-leveledit";
  inherit version;
```
