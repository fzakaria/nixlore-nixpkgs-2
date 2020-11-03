From: "RonanMacF" <RonanMacF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.vim-tmux-focus-events: init at unstable 2010-10-06
Date: Tue, 03 Nov 2020 23:31:28 +0000
Message-ID: <102661.rc517015933@nixpkgs.nixlore.dev>
In-Reply-To: <102661.rc517006430@nixpkgs.nixlore.dev>
References: <102661@nixpkgs.nixlore.dev> <102661.rc517006430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102661#discussion_r517015933
X-GitHub-Login: RonanMacF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -392,6 +392,24 @@ in rec {
> [...]
> +    meta = {
> +      homepage = "https://github.com/tmux-plugins/vim-tmux-focus-events";
> +      description = "Makes FocusGained and FocusLost autocommand events work in vim when using tmux";
> +      license = stdenv.lib.licenses.mit;
> +      platforms = stdenv.lib.platforms.unix;
> +      maintainers = with stdenv.lib.maintainers; [ ronanmacf ];
> +    };
> +  };

whoops I thought that would merge into the original commit. Is it ok as is or do I need to squash the commit?
