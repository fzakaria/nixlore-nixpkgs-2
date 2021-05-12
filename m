From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0verkill: fix darwin build
Date: Wed, 12 May 2021 16:26:15 +0000
Message-ID: <122657.rc631204773@nixpkgs.nixlore.dev>
In-Reply-To: <122657.patch.9b03a74fb536@nixpkgs.nixlore.dev>
References: <122657@nixpkgs.nixlore.dev> <122657.patch.9b03a74fb536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122657#discussion_r631204773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0verkill/default.nix b/pkgs/games/0verkill/default.nix
> @@ -5,6 +5,7 @@
>  , xorgproto
>  , libX11
>  , libXpm
> +, gcc
>  }:
>  
>  stdenv.mkDerivation rec {

```suggestion
gccStdenv.mkDerivation rec {
```
This should be more robust.
