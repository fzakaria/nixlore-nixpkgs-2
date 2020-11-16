From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Mon, 16 Nov 2020 16:16:49 +0000
Message-ID: <95275.rc524390476@nixpkgs.nixlore.dev>
In-Reply-To: <95275.rc522817362@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.rc522817362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r524390476
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -377,6 +377,17 @@ in rec {
>      };
>    };
>  
> +  tmux-fzf = mkDerivation {
> +    pluginName = "tmux-fzf";

Thank you so much for this write up. I appreciate the time it took. This connected a lot of dots for me, and made things much clearer.

> On this output. It shows fzf is installed in your profile, but the plugin should work irrespective of whether it is in your profile.

I don't know why it wasn't obvious to me, but this comment cleared it all up.

----

I'll give this some time tonight and hope to have it all working.
