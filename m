From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwin: add optional dependency libqaccessibilityclient
Date: Wed, 03 Nov 2021 16:19:14 +0000
Message-ID: <144286.rc742112472@nixpkgs.nixlore.dev>
In-Reply-To: <144286.patch.b7bdb154f622@nixpkgs.nixlore.dev>
References: <144286@nixpkgs.nixlore.dev> <144286.patch.b7bdb154f622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144286#discussion_r742112472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqaccessibilityclient/default.nix b/pkgs/development/libraries/libqaccessibilityclient/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchurl, cmake, qtbase, extra-cmake-modules }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libqaccessibilityclient";
> +  version = "0.4.1";
> +
> +  src = fetchurl {
> +    url = "https://download.kde.org/stable/${pname}/${pname}-${version}.tar.xz";

```suggestion
    url = "https://download.kde.org/stable/libqaccessibilityclient/libqaccessibilityclient-${version}.tar.xz";
```

Did you check if this is in the normal kde mirror?
