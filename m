From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:52:39 +0000
Message-ID: <108366.rc607379320@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.9b64e565fae2@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.9b64e565fae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/ubuntu-ui-toolkit/default.nix b/pkgs/desktops/lomiri/ubuntu-ui-toolkit/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +{ mkDerivation, fetchFromGitHub, lib
> +, qmake, perl, pkg-config
> +, qtbase, glib, libnih, qtpim, qtquickcontrols2, qtsystems, lttng-ust, qtgraphicaleffects, qtfeedback, python3
> +}:
> +
> +mkDerivation rec {
> +  pname = "ubuntu-ui-toolkit-unstable";
> +  version = "2020-11-06";

```suggestion
  pname = "ubuntu-ui-toolkit";
  version = "unstable-2020-11-06";
```
