From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 11:31:50 +0000
Message-ID: <182196.rc925494968@nixpkgs.nixlore.dev>
In-Reply-To: <182196.patch.41b32f6abae0@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.patch.41b32f6abae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925494968
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27870,6 +27870,8 @@ with pkgs;
>      texinfo = texinfo6_7; # Uses @setcontentsaftertitlepage, removed in 6.8.
>    };
>  
> +  ilspy = callPackage ../applications/misc/ilspy { };

```suggestion
  avaloniailspy = callPackage ../applications/misc/avaloniailspy { };
```

This *could* also be uppercase but I consider that bad

And other packagers have gone lowercase for the package name
https://repology.org/project/avaloniailspy/versions
