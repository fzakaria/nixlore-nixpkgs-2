From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:55:39 +0000
Message-ID: <108366.rc607380324@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.9979529d2c70@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.9979529d2c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/gmenuharness/default.nix b/pkgs/desktops/lomiri/gmenuharness/default.nix
> @@ -0,0 +1,31 @@
> +{ mkDerivation, lib, fetchFromGitHub
> +, cmake, cmake-extras
> +, glib, unity-api, qtbase, libqtdbustest
> +}:
> +
> +mkDerivation rec {
> +  pname = "gmenuharness-unstable";
> +  version = "2020-05-17";

```suggestion
  pname = "gmenuharness";
  version = "unstable-2020-05-17";
```
