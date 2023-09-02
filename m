From: "willswats" <willswats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprshade: init v0.9.3
Date: Sat, 02 Sep 2023 22:08:26 +0000
Message-ID: <252822.rc1314008748@nixpkgs.nixlore.dev>
In-Reply-To: <252822.rc1314005386@nixpkgs.nixlore.dev>
References: <252822@nixpkgs.nixlore.dev> <252822.rc1314005386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252822#discussion_r1314008748
X-GitHub-Login: willswats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5672,6 +5672,8 @@ with pkgs;
>      wlroots = wlroots_0_15;
>    };
>  
> +  hyprshade = python311Packages.callPackage ../applications/window-managers/hyprwm/hyprshade { };

I was getting errors otherwise. It's defined [here](https://github.com/loqusion/hyprshade/blob/main/pyproject.toml) under `[project]` there is `requires-python = ">=3.11,<4.0"`.
