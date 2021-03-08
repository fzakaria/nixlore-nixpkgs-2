From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (3)
Date: Mon, 08 Mar 2021 18:17:43 +0000
Message-ID: <115424.rc589643969@nixpkgs.nixlore.dev>
In-Reply-To: <115424.patch.8529cfe26831@nixpkgs.nixlore.dev>
References: <115424@nixpkgs.nixlore.dev> <115424.patch.8529cfe26831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115424#discussion_r589643969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openpa/default.nix b/pkgs/development/libraries/openpa/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://trac.mpich.org/projects/openpa";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ leenaars ];
> -    platforms = with lib.platforms; linux;
> +    platforms = with lib.platforms; unix;

```suggestion
    platforms = lib.platforms.unix;
```
