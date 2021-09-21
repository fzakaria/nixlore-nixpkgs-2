From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk2:_2.24.32_=E2=86=92_2.24.33?=
Date: Tue, 21 Sep 2021 14:03:00 +0000
Message-ID: <138797.rc713074196@nixpkgs.nixlore.dev>
In-Reply-To: <138797.patch.44b931469510@nixpkgs.nixlore.dev>
References: <138797@nixpkgs.nixlore.dev> <138797.patch.44b931469510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138797#discussion_r713074196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
> @@ -21,11 +21,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "gtk+";
> -  version = "2.24.32";
> +  version = "2.24.33";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/gtk+/2.24/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnome/sources/gtk+/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
```
