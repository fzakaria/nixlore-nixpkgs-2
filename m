From: "khaledhosny" <khaledhosny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: Remove redundant cairo dependency
Date: Sat, 12 Jun 2021 14:51:23 +0000
Message-ID: <126659.rc650400734@nixpkgs.nixlore.dev>
In-Reply-To: <126659.patch.b60636c8c078@nixpkgs.nixlore.dev>
References: <126659@nixpkgs.nixlore.dev> <126659.patch.b60636c8c078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126659#discussion_r650400734
X-GitHub-Login: khaledhosny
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

HarfBuzz does not have a direct dependency on FontConfig (the configure script used to check for it optionally, but it was actually unused).
