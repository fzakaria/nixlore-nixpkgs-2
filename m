From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:56:59 +0000
Message-ID: <108366.rc607380737@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.01986b4e640f@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.01986b4e640f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/dbus-cpp/default.nix b/pkgs/desktops/lomiri/dbus-cpp/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub, fetchpatch
> +, cmake, cmake-extras, lsb-release, properties-cpp
> +, boost, libxml2, dbus, process-cpp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dbus-cpp-unstable";
> +  version = "2018-04-09";

```suggestion
  pname = "dbus-cpp";
  version = "unstable-2018-04-09";
```
