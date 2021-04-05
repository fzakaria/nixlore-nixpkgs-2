From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:54:57 +0000
Message-ID: <108366.rc607380063@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.e6584ad7b153@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.e6584ad7b153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/libqtdbustest/default.nix b/pkgs/desktops/lomiri/libqtdbustest/default.nix
> @@ -0,0 +1,28 @@
> +{ mkDerivation, lib, fetchFromGitHub
> +, cmake, cmake-extras
> +, qtbase
> +}:
> +
> +mkDerivation rec {
> +  pname = "libqtdbustest-unstable";
> +  version = "2018-06-11";

```suggestion
  pname = "libqtdbustest";
  version = "unstable-2018-06-11";
```
