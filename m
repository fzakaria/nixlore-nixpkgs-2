From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.dracula: init at unstable-2020-10-08
Date: Fri, 13 Nov 2020 09:15:12 +0000
Message-ID: <100169.rc522821379@nixpkgs.nixlore.dev>
In-Reply-To: <100169.patch.3474c11c8015@nixpkgs.nixlore.dev>
References: <100169@nixpkgs.nixlore.dev> <100169.patch.3474c11c8015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100169#discussion_r522821379
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -184,6 +184,17 @@ in rec {
> [...]
> +    pluginName = "dracula";
> +    version = "unstable-2020-10-08";
> +    src = pkgs.fetchFromGitHub {
> +      owner = "dracula";
> +      repo = "tmux";
> +      rev = "8cf490184259bd423571415d4d73a20d8fb1850b";
> +      sha256 = "1x7v55z1ljq0757b6xsy1rxp598k3p53pcwx0pasb7ispbs1jjir";
> +    };

:books: Would it be possible to add the meta attributes, you can look at [resurrect](https://github.com/NixOS/nixpkgs/blob/440c5808a18980909ca2eb349d4819d266967e49/pkgs/misc/tmux-plugins/default.nix#L294-L319) as an example (omit `longDescription` if unavailable). You will also need to add yourself as a maintainer of this package.
