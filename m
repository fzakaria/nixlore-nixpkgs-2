From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motif: 2.3.6 -> 2.3.8; clarify license; adopt
Date: Sat, 10 Apr 2021 15:14:35 +0000
Message-ID: <118936.rc611056777@nixpkgs.nixlore.dev>
In-Reply-To: <118936.patch.a3251fb2e0ad@nixpkgs.nixlore.dev>
References: <118936@nixpkgs.nixlore.dev> <118936.patch.a3251fb2e0ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118936#discussion_r611056777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/motif/default.nix b/pkgs/development/libraries/motif/default.nix
> @@ -26,26 +26,27 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  enableParallelBuilding = true;
> 
>    meta = with lib; {
>      homepage = "https://motif.ics.com";
>      description = "Unix standard widget-toolkit and window-manager";
>      platforms = with platforms; linux ++ darwin;

```suggestion
    platforms = platforms.unix;
```
