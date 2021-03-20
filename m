From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x-gtk: set license to unfreeRedistributable
Date: Sat, 20 Mar 2021 14:41:41 +0000
Message-ID: <117019.rc598119599@nixpkgs.nixlore.dev>
In-Reply-To: <117019.patch.29ca7e63f817@nixpkgs.nixlore.dev>
References: <117019@nixpkgs.nixlore.dev> <117019.patch.29ca7e63f817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117019#discussion_r598119599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/snes9x-gtk/default.nix b/pkgs/misc/emulators/snes9x-gtk/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>        includes some real gems that were only ever released in Japan.
>      '';
>  
> -    license = licenses.lgpl2;
> +    license = licenses.unfreeRedistributable;

```suggestion
    # see https://github.com/snes9xgit/snes9x/blob/master/LICENSE for exact details
    license = licenses.unfreeRedistributable;
```
