From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.dracula: init at unstable-2020-12-2
Date: Sun, 29 Nov 2020 08:07:18 +0000
Message-ID: <104652.rc532172278@nixpkgs.nixlore.dev>
In-Reply-To: <104652.rc531532534@nixpkgs.nixlore.dev>
References: <104652@nixpkgs.nixlore.dev> <104652.rc531532534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104652#discussion_r532172278
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -127,6 +127,17 @@ in rec {
> [...]
> +    pluginName = "dracula";
> +    version = "1.0.1";
> +    src = fetchFromGitHub {
> +      owner = "dracula";
> +      repo = "tmux";
> +      rev = "cb1d420a6267c600a8ef0e7a3c00e2474b30ae99";
> +      sha256 = "1hz2grgq6h9lb0n33rl12qjslnky6zs4r494fcb9h08vym9z9sj0";
> +    };

Done 👍
