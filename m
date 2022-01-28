From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.controller-topology-project: init at unstable-2022-01-22
Date: Fri, 28 Jan 2022 00:43:37 +0000
Message-ID: <155249.rc794114736@nixpkgs.nixlore.dev>
In-Reply-To: <155249.rc790208263@nixpkgs.nixlore.dev>
References: <155249@nixpkgs.nixlore.dev> <155249.rc790208263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155249#discussion_r794114736
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
> @@ -171,4 +153,8 @@ let self = rec {
>    trakt-module = callPackage ../applications/video/kodi/addons/trakt-module { };
>  
>    trakt = callPackage ../applications/video/kodi/addons/trakt { };
> +
> +  # deprecated or renamed packages
> +
> +  controllers = throw "kodi.packages.controllers has been replaced with kodi.packages.controller-topology-project - a package which contains a large number of controller profiles." { };

Let me know if this works for you @SuperSandro2000. Thanks!
