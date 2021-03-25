From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytrainer: 2.0.1 -> 2.0.2
Date: Thu, 25 Mar 2021 00:41:11 +0000
Message-ID: <117500.rc600965204@nixpkgs.nixlore.dev>
In-Reply-To: <117500.rc600819574@nixpkgs.nixlore.dev>
References: <117500@nixpkgs.nixlore.dev> <117500.rc600819574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117500#discussion_r600965204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pytrainer/default.nix b/pkgs/applications/misc/pytrainer/default.nix
> @@ -1,81 +1,76 @@
> [...]
>      setuptools
> +    requests
> +    gdal
>    ];
>  
>    nativeBuildInputs = [
>      gobject-introspection
>      wrapGAppsHook

that is the default if it is not set to true
