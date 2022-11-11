From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-desktop-manager: 0.9.1 -> 2022.5, rename to RESP.app
Date: Fri, 11 Nov 2022 12:54:17 +0000
Message-ID: <200557.rc1020194719@nixpkgs.nixlore.dev>
In-Reply-To: <200557.rc1020099517@nixpkgs.nixlore.dev>
References: <200557@nixpkgs.nixlore.dev> <200557.rc1020099517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200557#discussion_r1020194719
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/resp-app/default.nix b/pkgs/applications/misc/resp-app/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +, wrapQtAppsHook
> +, zstd
> +}:
> +
> +let
> +  redis-rdb-tools = with python3Packages; buildPythonPackage rec {
> +    pname = "redis-rdb-tools";
> +    version = "resp_rdbtools-0.1.15";

Found out it's already packaged as `rdbtools` and only needs a patch to work with `RESP.app`
