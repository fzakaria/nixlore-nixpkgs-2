From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Wed, 29 Sep 2021 21:31:08 +0000
Message-ID: <139144.rc718900013@nixpkgs.nixlore.dev>
In-Reply-To: <139144.patch.2c34edbcd84d@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.patch.2c34edbcd84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r718900013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17541,6 +17541,8 @@ with pkgs;
>  
>    libsoup = callPackage ../development/libraries/libsoup { };
>  
> +  libsoup3 = callPackage ../development/libraries/libsoup/3.x.nix { };

```suggestion
  libsoup_3 = callPackage ../development/libraries/libsoup/3.nix { };
```
