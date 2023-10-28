From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sat, 28 Oct 2023 23:52:47 +0000
Message-ID: <257780.rc1375335952@nixpkgs.nixlore.dev>
In-Reply-To: <257780.r1702851184@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.r1702851184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1375335952
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
> @@ -2,17 +2,15 @@
>  , lib
>  , blender
>  , makeWrapper
> -, python3Packages
> -}:
> -{ name ? "wrapped"
> -, packages ? []
> +, extraModules ? []

Nit: here in a few other places the spaces in brackets and parentheses don't seem to be used consistently? Like, sometimes it's `[ a ]`, and sometimes it's `[a]` within the same file. I think it's usually ok to mimic/preserve whatever style the file has been using
