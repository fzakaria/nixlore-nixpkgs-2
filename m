From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update tmux-resurrect and tmux-continuum
Date: Thu, 29 Oct 2020 09:25:41 +0000
Message-ID: <101971.rc514115408@nixpkgs.nixlore.dev>
In-Reply-To: <101971.patch.90fd158c7998@nixpkgs.nixlore.dev>
References: <101971@nixpkgs.nixlore.dev> <101971.patch.90fd158c7998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101971#discussion_r514115408
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -66,14 +66,32 @@ in rec {
> [...]
> +        Together, these features enable uninterrupted tmux usage. No matter the
> +        computer or server restarts, if the machine is on, tmux will be there how
> +        you left it off the last time it was used.
> +      '';
> +      license = stdenv.lib.licenses.mit;
> +      platforms = stdenv.lib.platforms.unix;
> +      maintainers = with stdenv.lib.maintainers; [ ronanmacf ];
> +    }

Missing `;`
