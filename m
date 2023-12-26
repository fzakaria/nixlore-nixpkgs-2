From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.t-smart-tmux-session-manager: init at 2.8.0
Date: Tue, 26 Dec 2023 22:31:50 +0000
Message-ID: <252214.rc1436633348@nixpkgs.nixlore.dev>
In-Reply-To: <252214.rc1434299355@nixpkgs.nixlore.dev>
References: <252214@nixpkgs.nixlore.dev> <252214.rc1434299355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252214#discussion_r1436633348
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -648,6 +648,28 @@ in rec {
>      inherit mkTmuxPlugin;
>    };
>  
> +  t-smart-tmux-session-manager = mkTmuxPlugin {
> +    pluginName = "t-smart-tmux-session-manager";
> +    version = "unstable-2023-06-05";

I think so. Thanks.

Do you have hangs with 2.8.0? On my computer it seems to hang when I use ctrl+b + T
