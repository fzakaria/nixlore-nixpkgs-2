From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins: init catppuccin theme at e2561de
Date: Wed, 01 Mar 2023 12:31:41 +0000
Message-ID: <218877.rc1121647768@nixpkgs.nixlore.dev>
In-Reply-To: <218877.patch.7da77056fbb4@nixpkgs.nixlore.dev>
References: <218877@nixpkgs.nixlore.dev> <218877.patch.7da77056fbb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218877#discussion_r1121647768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -90,6 +90,27 @@ in rec {
>      };
>    };
>  
> +  catppuccin = mkTmuxPlugin {
> +    pluginName = "catppuccin";
> +    version = "e2561de";

Please use the unstable format, see below how to use it
