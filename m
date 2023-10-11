From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 11 Oct 2023 21:49:29 +0000
Message-ID: <258812.rc1355818967@nixpkgs.nixlore.dev>
In-Reply-To: <258812.patch.2e14d8ba72b0@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.patch.2e14d8ba72b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1355818967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -15,7 +15,7 @@
>    # optional dependencies
>  , cups ? null, postgresql ? null
>  , withGtk3 ? false, dconf, gtk3
> -, qttranslations ? null
> +, withQttranslation ? true, qttranslations ? null

```suggestion
, withQttranslation ? true, qttranslations
```
if we have an option, we don't need the nullable
