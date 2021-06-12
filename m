From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: Remove redundant cairo dependency
Date: Sat, 12 Jun 2021 21:15:54 +0000
Message-ID: <126659.rc650437194@nixpkgs.nixlore.dev>
In-Reply-To: <126659.rc650400734@nixpkgs.nixlore.dev>
References: <126659@nixpkgs.nixlore.dev> <126659.rc650400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126659#discussion_r650437194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -4,7 +4,7 @@
>  , pkg-config
>  , glib
>  , freetype
> -, cairo
> +, fontconfig

Thank you for fixing the configure script _and_ pointing this out. :+1: 

I only had to update it to remove `fontconfig`.
