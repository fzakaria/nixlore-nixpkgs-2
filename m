From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polymake: 3.2.rc4 -> 4.4
Date: Sun, 25 Jul 2021 22:24:27 +0000
Message-ID: <131493.rc676210346@nixpkgs.nixlore.dev>
In-Reply-To: <131493.patch.045d6f35d92e@nixpkgs.nixlore.dev>
References: <131493@nixpkgs.nixlore.dev> <131493.patch.045d6f35d92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131493#discussion_r676210346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/polymake/default.nix b/pkgs/applications/science/math/polymake/default.nix
> @@ -38,8 +45,8 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Software for research in polyhedral geometry";
> -    license = lib.licenses.gpl2 ;
> -    maintainers = [lib.maintainers.raskin];
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = lib.teams.sage.members;
>      platforms = lib.platforms.linux;

```suggestion
    license = licenses.gpl2Plus;
    maintainers = teams.sage.members;
    platforms = platforms.linux;
```
