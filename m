From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcalc: enable on darwin
Date: Thu, 28 Oct 2021 09:40:44 +0000
Message-ID: <143334.rc738219605@nixpkgs.nixlore.dev>
In-Reply-To: <143334.patch.89707c93aa20@nixpkgs.nixlore.dev>
References: <143334@nixpkgs.nixlore.dev> <143334.patch.89707c93aa20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143334#discussion_r738219605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pcalc/default.nix b/pkgs/applications/science/math/pcalc/default.nix
> @@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://vapier.github.io/pcalc/";
>      description = "Programmer's calculator";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus;
>      maintainers = with lib.maintainers; [ ftrvxmtrx ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
