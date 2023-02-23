From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: 9.5.1 -> 9.6.0
Date: Thu, 23 Feb 2023 16:59:43 +0000
Message-ID: <217873.rc1115991088@nixpkgs.nixlore.dev>
In-Reply-To: <217873.patch.056e7c94f718@nixpkgs.nixlore.dev>
References: <217873@nixpkgs.nixlore.dev> <217873.patch.056e7c94f718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217873#discussion_r1115991088
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vieb/default.nix b/pkgs/applications/networking/browsers/vieb/default.nix
> @@ -1,23 +1,26 @@
> -{ mkYarnPackage, fetchFromGitHub, electron, makeWrapper, makeDesktopItem, lib }:
> +{ buildNpmPackage, fetchFromGitHub, electron, makeWrapper, makeDesktopItem, nix-update-script, lib }:
>  
>  let
>    srcInfo = builtins.fromJSON (builtins.readFile ./pin.json);
>  in

```suggestion
```

This is now dead code you probably want to remove
