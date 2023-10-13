From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Fri, 13 Oct 2023 14:36:37 +0000
Message-ID: <260580.rc1358353086@nixpkgs.nixlore.dev>
In-Reply-To: <260580.r1676635648@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.r1676635648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1358353086
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25346,6 +25346,8 @@ with pkgs;
>  
>    trillian = callPackage ../tools/misc/trillian { };
>  
> +  tslib = callPackage ../by-name/ts/tslib/package.nix { };
> +

Packages in the by-name hierarchy shouldn't be added to `all-packages.nix`. See also https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme.

```suggestion
```
