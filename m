From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Tue, 24 Nov 2020 05:13:38 +0000
Message-ID: <95275.rc529207507@nixpkgs.nixlore.dev>
In-Reply-To: <95275.rc522776971@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.rc522776971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r529207507
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -377,6 +377,17 @@ in rec {
> [...]
> +    pluginName = "tmux-fzf";
> +    version = "unstable-2020-11-12";
> +    src = fetchFromGitHub {
> +      owner = "sainnhe";
> +      repo = "tmux-fzf";
> +      rev = "570f8baff3cb176d7339eb42cddc98e5695458f7";
> +      sha256 = "0vavbmwhpqxk26avzbnjjswsv6cd7s0sdilwppxqjdif2zm6jg9k";
> +    };

Added in the latest commit.
