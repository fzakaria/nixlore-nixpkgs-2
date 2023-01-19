From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pikchr: enable tcl support (and related stuff)
Date: Thu, 19 Jan 2023 14:42:56 +0000
Message-ID: <211550.rc1081364721@nixpkgs.nixlore.dev>
In-Reply-To: <211550.rc1081309197@nixpkgs.nixlore.dev>
References: <211550@nixpkgs.nixlore.dev> <211550.rc1081309197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211550#discussion_r1081364721
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pikchr/default.nix b/pkgs/tools/graphics/pikchr/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , stdenv
>  , fetchurl
> +, tcl # optional, pass null to disable

Since when that changed? I remember this pattern being used in quite a few places
