From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pikchr: enable tcl support (and related stuff)
Date: Thu, 19 Jan 2023 14:05:54 +0000
Message-ID: <211550.rc1081309197@nixpkgs.nixlore.dev>
In-Reply-To: <211550.patch.7f0ebaecd107@nixpkgs.nixlore.dev>
References: <211550@nixpkgs.nixlore.dev> <211550.patch.7f0ebaecd107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211550#discussion_r1081309197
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

This is not recommended. Use this instead:

```suggestion
, enableTcl ? true, tcl
```
