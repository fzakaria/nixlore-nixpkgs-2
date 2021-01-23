From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icr: 0.8.0 -> unstable-2020-10-05
Date: Sat, 23 Jan 2021 21:21:55 +0000
Message-ID: <110436.rc563200944@nixpkgs.nixlore.dev>
In-Reply-To: <110436.patch.93b4a986446a@nixpkgs.nixlore.dev>
References: <110436@nixpkgs.nixlore.dev> <110436.patch.93b4a986446a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110436#discussion_r563200944
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/icr/default.nix b/pkgs/development/tools/icr/default.nix
> @@ -1,15 +1,26 @@
> [...]
> +, libyaml
> +, zlib
> +}:
>  
>  crystal.buildCrystalPackage rec {
>    pname = "icr";
> -  version = "0.8.0";
> +  version = "0.8.0.20201006";

```suggestion
  version = "unstable-2020-10-05";
```

If this is not a tag on github please use unstable-XXXX-XX-XX with the date of the commit.
[Commit in question was on the 5th of october.](https://github.com/crystal-community/icr/commit/8c57cd7c1fdf8088cb05c1587bd6c40d244a8a80)
