From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:55:09 +0000
Message-ID: <108366.rc607380127@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.44249af41aa6@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.44249af41aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/libqtdbusmock/default.nix b/pkgs/desktops/lomiri/libqtdbusmock/default.nix
> @@ -0,0 +1,30 @@
> +{ mkDerivation, lib, fetchFromGitHub
> +, cmake, cmake-extras
> +, qtbase, libqtdbustest, networkmanager
> +}:
> +
> +mkDerivation rec {
> +  pname = "libqtdbusmock-unstable";
> +  version = "2019-09-09";

```suggestion
  pname = "libqtdbusmock";
  version = "unstable-2019-09-09";
```
