From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keybase,kbfs: 5.8.1 -> 5.9.0, keybase-gui: 5.8.1 -> 5.9.1
Date: Fri, 28 Jan 2022 10:51:27 +0000
Message-ID: <157111.rc794397530@nixpkgs.nixlore.dev>
In-Reply-To: <157111.patch.c29cbda93680@nixpkgs.nixlore.dev>
References: <157111@nixpkgs.nixlore.dev> <157111.patch.c29cbda93680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157111#discussion_r794397530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
> @@ -1,24 +1,25 @@
> -{ stdenv, substituteAll, lib, buildGoPackage, fetchFromGitHub
> +{ stdenv, substituteAll, lib, buildGoModule, fetchFromGitHub
>  , AVFoundation, AudioToolbox, ImageIO, CoreMedia
>  , Foundation, CoreGraphics, MediaToolbox
> -, gnupg
> +, gnupg, ...

```suggestion
, gnupg
```
