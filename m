From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/*: add trivial defaultText to options where applicable
Date: Sun, 05 Dec 2021 23:32:44 +0000
Message-ID: <147441.rc762633124@nixpkgs.nixlore.dev>
In-Reply-To: <147441.patch.c694c35f9da1@nixpkgs.nixlore.dev>
References: <147441@nixpkgs.nixlore.dev> <147441.patch.c694c35f9da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147441#discussion_r762633124
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -48,7 +48,7 @@ let
>  in
>  {
>    options.services.epgstation = {
> -    enable = mkEnableOption pkgs.epgstation.meta.description;
> +    enable = mkEnableOption "DTV Software in Japan";

```suggestion
    enable = mkEnableOption "EPGStation: DTV Software in Japan";
```
