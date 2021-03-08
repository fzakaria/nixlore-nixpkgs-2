From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (3)
Date: Mon, 08 Mar 2021 18:17:32 +0000
Message-ID: <115424.rc589643857@nixpkgs.nixlore.dev>
In-Reply-To: <115424.patch.23d7ea3d2a44@nixpkgs.nixlore.dev>
References: <115424@nixpkgs.nixlore.dev> <115424.patch.23d7ea3d2a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115424#discussion_r589643857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gensio/default.nix b/pkgs/development/libraries/gensio/default.nix
> @@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://sourceforge.net/projects/ser2net/";
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ emantor ];
> -    platforms = with platforms; linux;
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
