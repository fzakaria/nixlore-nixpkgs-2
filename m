From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gkrellm: add desktop file, maintainer; other fixups
Date: Thu, 11 Feb 2021 16:05:04 +0000
Message-ID: <112767.rc574623892@nixpkgs.nixlore.dev>
In-Reply-To: <112767.patch.12b185c04060@nixpkgs.nixlore.dev>
References: <112767@nixpkgs.nixlore.dev> <112767.patch.12b185c04060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112767#discussion_r574623892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gkrellm/default.nix b/pkgs/applications/misc/gkrellm/default.nix
> @@ -1,8 +1,21 @@
>  { lib, fetchurl, stdenv, gettext, pkg-config, glib, gtk2, libX11, libSM, libICE, which
> +, makeDesktopItem, wrapGAppsHook
>  , IOKit ? null }:

```suggestion
, IOKit }:
```
