From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.better-mouse-mode: init at unstable-2017-10-16
Date: Sat, 06 Jun 2020 15:21:30 +0000
Message-ID: <89477.rc436276824@nixpkgs.nixlore.dev>
In-Reply-To: <89477.rc436220846@nixpkgs.nixlore.dev>
References: <89477@nixpkgs.nixlore.dev> <89477.rc436220846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89477#discussion_r436276824
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -64,6 +64,17 @@ in rec {
> [...]
> +    version = "unstable-2017-10-16";
> +    src = fetchFromGitHub {
> +      owner = "NHDaly";
> +      repo = "tmux-better-mouse-mode";
> +      rev = "aa59077c635ab21b251bd8cb4dc24c415e64a58e";
> +      hash = "sha256:nPNa3JvDgptGvy2vpo0WSZytyu7kFSEn/Jp/OGA0ZBg=";
> +    };
> +  };

I wasn’t aware that the plugin was unmaintained, I’ll close this PR.
