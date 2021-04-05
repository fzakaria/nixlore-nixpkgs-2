From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:53:20 +0000
Message-ID: <108366.rc607379552@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.8e82c8726ba2@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.8e82c8726ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/ubuntu-app-launch/default.nix b/pkgs/desktops/lomiri/ubuntu-app-launch/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchFromGitHub
> +, cmake, cmake-extras
> +, gobject-introspection, lttng-ust, json-glib, zeitgeist, dbus, dbus-test-runner, mir_1, curl, unity-api, gtest, gmock, properties-cpp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ubuntu-app-launch-unstable";
> +  version = "2018-11-03";

```suggestion
  pname = "ubuntu-app-launch";
  version = "unstable-2018-11-03";
```
