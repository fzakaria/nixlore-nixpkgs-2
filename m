From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pikchr: enable tcl support (and related stuff)
Date: Thu, 19 Jan 2023 15:12:39 +0000
Message-ID: <211550.rc1081411796@nixpkgs.nixlore.dev>
In-Reply-To: <211550.rc1081309197@nixpkgs.nixlore.dev>
References: <211550@nixpkgs.nixlore.dev> <211550.rc1081309197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211550#discussion_r1081411796
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pikchr/default.nix b/pkgs/tools/graphics/pikchr/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , stdenv
>  , fetchurl
> +, tcl # optional, pass null to disable

This is not hard to find instances of "remove `? null`" among pull requests. #207724 is a typical example.

On the other hand, `enableFeatures` was always standard.
