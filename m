From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Wed, 13 Sep 2023 13:09:07 +0000
Message-ID: <254772.rc1324491069@nixpkgs.nixlore.dev>
In-Reply-To: <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev> <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#discussion_r1324491069
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix b/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
> @@ -0,0 +1,385 @@
> [...]
> +with python3Packages; let
> +  mkPluginCfg =
> +    { name
> +    , requires ? [ ]
> +    , requiresUnpackaged ? [ ]
> +    , optional ? [ ]
> +    , warnings ? [ ]
> +    ,

```suggestion

```
