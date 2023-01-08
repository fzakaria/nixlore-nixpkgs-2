From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hakuneko: initial x86_64-darwin support
Date: Sun, 08 Jan 2023 23:22:18 +0000
Message-ID: <193606.rc1064219367@nixpkgs.nixlore.dev>
In-Reply-To: <193606.patch.12a98a02990a@nixpkgs.nixlore.dev>
References: <193606@nixpkgs.nixlore.dev> <193606.patch.12a98a02990a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193606#discussion_r1064219367
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hakuneko/default.nix b/pkgs/tools/misc/hakuneko/default.nix
> @@ -8,67 +8,12 @@
>  , stdenv
>  , lib
>  , wrapGAppsHook
> +, callPackage

There appears to be some unused imports above.
