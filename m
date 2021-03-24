From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytrainer: 2.0.1 -> 2.0.2
Date: Wed, 24 Mar 2021 19:36:56 +0000
Message-ID: <117500.rc600819574@nixpkgs.nixlore.dev>
In-Reply-To: <117500.patch.e4e566907f78@nixpkgs.nixlore.dev>
References: <117500@nixpkgs.nixlore.dev> <117500.patch.e4e566907f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117500#discussion_r600819574
X-GitHub-Login: jtojnar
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

Suprised this works without `strictDeps = false`
