From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Fri, 13 Nov 2020 08:15:31 +0000
Message-ID: <95275.rc522776971@nixpkgs.nixlore.dev>
In-Reply-To: <95275.patch.b6340e5030cd@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.patch.b6340e5030cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r522776971
X-GitHub-Login: timstott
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

:books: Would it be possible to add the meta attributes, you can look at [resurrect](https://github.com/NixOS/nixpkgs/blob/440c5808a18980909ca2eb349d4819d266967e49/pkgs/misc/tmux-plugins/default.nix#L294-L319) as an example (omit `longDescription` if unavailable). You will also need to add yourself as a maintainer of this package.
