From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sat, 25 Nov 2023 03:15:08 +0000
Message-ID: <251465.rc1404709528@nixpkgs.nixlore.dev>
In-Reply-To: <251465.patch.673432ef6ea1@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.patch.673432ef6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1404709528
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -808,6 +810,12 @@ with pkgs;
> [...]
>    sea-orm-cli = callPackage ../development/tools/sea-orm-cli { };
>  
> +  vcpkg-tool = callPackage ../by-name/vc/vcpkg-tool/package.nix {
> +    fmt = fmt_10;
> +  };
> +
> +  vcpkg = callPackage ../by-name/vc/vcpkg/package.nix {  };
> +

```suggestion
```
