From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.t-smart-tmux-session-manager: init at 2.8.0
Date: Thu, 21 Dec 2023 16:49:44 +0000
Message-ID: <252214.rc1434299355@nixpkgs.nixlore.dev>
In-Reply-To: <252214.patch.9404f2ac4345@nixpkgs.nixlore.dev>
References: <252214@nixpkgs.nixlore.dev> <252214.patch.9404f2ac4345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252214#discussion_r1434299355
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

Can you use the tag of the latest version? Like https://github.com/NixOS/nixpkgs/blob/e59598bda7846853e96f479d900c0f4970b31346/pkgs/misc/tmux-plugins/default.nix#L460-L472
