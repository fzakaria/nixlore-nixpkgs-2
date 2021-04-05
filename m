From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:55:26 +0000
Message-ID: <108366.rc607380213@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.7107863522aa@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.7107863522aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/indicator-network/default.nix b/pkgs/desktops/lomiri/indicator-network/default.nix
> @@ -0,0 +1,40 @@
> +{ mkDerivation, lib, fetchFromGitHub
> +, cmake, cmake-extras, intltool
> +, qtbase, unity-api, ofono, networkmanager, libsecret, url-dispatcher, gsettings-qt, libqofono, libqtdbustest, libqtdbusmock, gmenuharness
> +}:
> +
> +mkDerivation rec {
> +  pname = "indicator-network-unstable";
> +  version = "2019-09-07";

```suggestion
  pname = "indicator-network";
  version = "unstable-2019-09-07";
```
