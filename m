From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.15.2 -> 1.17.5
Date: Tue, 07 Nov 2023 20:08:17 +0000
Message-ID: <254708.rc1385497801@nixpkgs.nixlore.dev>
In-Reply-To: <254708.rc1384197811@nixpkgs.nixlore.dev>
References: <254708@nixpkgs.nixlore.dev> <254708.rc1384197811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254708#discussion_r1385497801
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libheif/default.nix b/pkgs/development/libraries/libheif/default.nix
> @@ -1,14 +1,15 @@
> [...]
>  , pkg-config
>  , dav1d
>  , rav1e
>  , libde265
>  , x265
>  , libpng
>  , libjpeg
> +, libwebp

I think I'd originally had a build error without it however at least now, I don't.

Removed in https://github.com/NixOS/nixpkgs/pull/254708/commits/de0104d374dd04034686b32a29aaaf004b3ef3bc
