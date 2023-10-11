From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Wed, 11 Oct 2023 16:52:43 +0000
Message-ID: <251465.rc1355374788@nixpkgs.nixlore.dev>
In-Reply-To: <251465.patch.673432ef6ea1@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.patch.673432ef6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1355374788
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -496,6 +496,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) AppKit;
>    };
>  
> +  cmakerc = callPackage ../development/libraries/cmakerc { };

Since we are now in the _by-name era_, can you move this file `development/libraries/cmakerc/default.nix` to `by-name/cm/cmakerc/package.nix`?

```suggestion
```
