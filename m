From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Move TODO aliases to aliases.nix
Date: Sun, 14 Mar 2021 18:27:09 +0000
Message-ID: <116335.rc593941308@nixpkgs.nixlore.dev>
In-Reply-To: <116335.patch.3453b89f4bba@nixpkgs.nixlore.dev>
References: <116335@nixpkgs.nixlore.dev> <116335.patch.3453b89f4bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116335#discussion_r593941308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -384,10 +388,12 @@ mapAliases ({
>    lua5_expat = luaPackages.luaexpat; # added 2017-05-02
>    lua5_sec = luaPackages.luasec; # added 2017-05-02
>    lxappearance-gtk3 = throw "lxappearance-gtk3 has been removed. Use lxappearance instead, which now defaults to Gtk3";  # added 2020-06-03
> +  xz = xz; # moved from top-level 2021-03-14

```suggestion
  lzma = xz; # moved from top-level 2021-03-14
```
