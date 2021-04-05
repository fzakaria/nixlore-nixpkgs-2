From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:51:03 +0000
Message-ID: <108366.rc607378808@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.d536c5f787c3@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.d536c5f787c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607378808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/url-dispatcher/default.nix b/pkgs/desktops/lomiri/url-dispatcher/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, fetchFromGitHub
> +, cmake, cmake-extras, intltool, python3
> +, ubuntu-app-launch, glib, mir_1, json-glib, dbus-test-runner, sqlite, libapparmor, dbus
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "url-dispatcher-unstable";
> +  version = "2020-09-25";

```suggestion
  pname = "url-dispatcher";
  version = "unstable-2020-09-25";
```
