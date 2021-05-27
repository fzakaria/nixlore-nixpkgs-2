From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {dockbarx,xfce.xfce4-dockbarx-plugin}: update and fixes
Date: Thu, 27 May 2021 03:26:41 +0000
Message-ID: <121433.rc640261237@nixpkgs.nixlore.dev>
In-Reply-To: <121433.patch.b945329a0cc3@nixpkgs.nixlore.dev>
References: <121433@nixpkgs.nixlore.dev> <121433.patch.b945329a0cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121433#discussion_r640261237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dockbarx/default.nix b/pkgs/applications/misc/dockbarx/default.nix
> @@ -1,41 +1,84 @@
> [...]
> -python2Packages.buildPythonApplication rec {
> -  ver = "0.93";
> -  name = "dockbarx-${ver}";
> +python3Packages.buildPythonApplication rec {
> +  pname = "dockbarx";
> +  version = "${ver}-${rev}";
> +  ver = "1.0-beta";
> +  rev = "d98020e";

Please use the long rev.
