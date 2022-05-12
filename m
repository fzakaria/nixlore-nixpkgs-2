From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidsvn: fix the build
Date: Thu, 12 May 2022 09:25:34 +0000
Message-ID: <172540.rc871158863@nixpkgs.nixlore.dev>
In-Reply-To: <172540.patch.05f976210a24@nixpkgs.nixlore.dev>
References: <172540@nixpkgs.nixlore.dev> <172540.patch.05f976210a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172540#discussion_r871158863
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rapidsvn/default.nix b/pkgs/applications/version-management/rapidsvn/default.nix
> @@ -18,12 +18,27 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    meta = {
>      description = "Multi-platform GUI front-end for the Subversion revision system";
>      homepage = "http://rapidsvn.tigris.org/";
>      license = lib.licenses.gpl3Plus;
>      maintainers = [ lib.maintainers.viric ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
