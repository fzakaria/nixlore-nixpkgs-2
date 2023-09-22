From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland: 23.2.0 -> 23.2.1
Date: Fri, 22 Sep 2023 11:23:13 +0000
Message-ID: <256572.rc1334252157@nixpkgs.nixlore.dev>
In-Reply-To: <256572.patch.5f93ede9243e@nixpkgs.nixlore.dev>
References: <256572@nixpkgs.nixlore.dev> <256572.patch.5f93ede9243e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256572#discussion_r1334252157
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -39,15 +39,16 @@
>  , xorgproto
>  , xtrans
>  , zlib
> -, defaultFontPath ? "" }:
> +, defaultFontPath ? ""
> +, gitUpdater}:

```
, gitUpdater
}:
```
