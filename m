From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] taler-exchange: 0.8.1 -> 0.8.5 and taler-merchant: 0.8.0 -> 0.8.3
Date: Tue, 05 Oct 2021 08:33:06 +0000
Message-ID: <140477.rc722012080@nixpkgs.nixlore.dev>
In-Reply-To: <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev> <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477#discussion_r722012080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -1,57 +1,103 @@
>  { lib, stdenv, fetchurl, curl, gnunet, jansson, libgcrypt, libmicrohttpd
> -, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite }:
> +, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite, autoreconfHook, jinja2, recutils, wget, jq, gettext, texinfo}:

```suggestion
, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite, autoreconfHook, jinja2, recutils, wget, jq, gettext, texinfo
}:
```
