From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macdylibbundler: deleted duplicate dylibbundler
Date: Sun, 25 Apr 2021 06:41:34 +0000
Message-ID: <119486.rc619760630@nixpkgs.nixlore.dev>
In-Reply-To: <119486.patch.87ee2ca2b494@nixpkgs.nixlore.dev>
References: <119486@nixpkgs.nixlore.dev> <119486.patch.87ee2ca2b494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119486#discussion_r619760630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -168,6 +168,7 @@ mapAliases ({
>    dvb_apps = throw "dvb_apps has been removed."; # added 2020-11-03
>    dwarf_fortress = dwarf-fortress; # added 2016-01-23
>    dwm-git = throw "dwm-git has been removed from nixpkgs, as it had no updates for 2 years not serving it's purpose."; # added 2021-02-07
> +  dylibbundler = macdylibbundler; # 2021-04-24

```suggestion
  dylibbundler = macdylibbundler; # added 2021-04-24
```
