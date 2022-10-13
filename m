From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: make usage of luaPackages less confusing
Date: Thu, 13 Oct 2022 00:25:55 +0000
Message-ID: <195732.rc994002527@nixpkgs.nixlore.dev>
In-Reply-To: <195732.patch.d2a35abcf541@nixpkgs.nixlore.dev>
References: <195732@nixpkgs.nixlore.dev> <195732.patch.d2a35abcf541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195732#discussion_r994002527
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32247,7 +32247,7 @@ with pkgs;
>    };
>  
>    neovimUtils = callPackage ../applications/editors/neovim/utils.nix {
> -    inherit (lua51Packages) buildLuarocksPackage;
> +    lua = lua5_1;

```suggestion
    lua = luajit;
```
