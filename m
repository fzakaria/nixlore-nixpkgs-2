From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:41:56 +0000
Message-ID: <108022.rc550419609@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550419609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rigsofrods/default.nix b/pkgs/games/rigsofrods/default.nix
> @@ -25,17 +25,17 @@ stdenv.mkDerivation rec {
> [...]
> +  meta = with stdenv.lib; {
>      description = "3D simulator game where you can drive, fly and sail various vehicles";
>      homepage = "http://rigsofrods.sourceforge.net/";
> -    license = stdenv.lib.licenses.gpl3;
> -    maintainers = with stdenv.lib.maintainers; [raskin];
> -    platforms = stdenv.lib.platforms.linux;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [raskin];

```suggestion
    maintainers = with maintainers; [ raskin ];
```
