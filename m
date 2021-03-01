From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.2.1 -> 2.3
Date: Mon, 01 Mar 2021 16:55:42 +0000
Message-ID: <114717.rc584883636@nixpkgs.nixlore.dev>
In-Reply-To: <114717.patch.70ef3914bc72@nixpkgs.nixlore.dev>
References: <114717@nixpkgs.nixlore.dev> <114717.patch.70ef3914bc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114717#discussion_r584883636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
> @@ -48,10 +70,11 @@ stdenv.mkDerivation rec {
>        --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"
>        --prefix LUA_PATH ';' "${luaKitPath};$LUA_PATH"
>        --prefix LUA_CPATH ';' "$LUA_CPATH"
> -    )
> +                                                                          )

```suggestion
    )
```
