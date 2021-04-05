From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:51:55 +0000
Message-ID: <108366.rc607379086@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.7d2352cac3f2@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.7d2352cac3f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/unity-api/default.nix b/pkgs/desktops/lomiri/unity-api/default.nix
> @@ -0,0 +1,38 @@
> +{ mkDerivation, lib, fetchFromGitHub
> +, cmake, cmake-extras, libqtdbustest, qtbase, qtquickcontrols2
> +, glib
> +}:
> +
> +mkDerivation rec {
> +  pname = "unity-api-unstable";
> +  version = "2020-10-16";

```suggestion
  pname = "unity-api";
  version = "unstable-2020-10-16";
```
