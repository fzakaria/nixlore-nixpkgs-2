From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Wed, 13 Sep 2023 19:48:59 +0000
Message-ID: <254772.rc1325006284@nixpkgs.nixlore.dev>
In-Reply-To: <254772.rc1324491069@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev> <254772.rc1324491069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#discussion_r1325006284
X-GitHub-Login: augustebaum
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

`nixpkgs-fmt` did that so I'll just leave it as is
