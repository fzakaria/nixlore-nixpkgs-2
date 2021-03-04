From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbonsai: init at 1.0.0
Date: Thu, 04 Mar 2021 11:05:40 +0000
Message-ID: <115062.rc587373917@nixpkgs.nixlore.dev>
In-Reply-To: <115062.patch.75078f712d5c@nixpkgs.nixlore.dev>
References: <115062@nixpkgs.nixlore.dev> <115062.patch.75078f712d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115062#discussion_r587373917
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cbonsai/default.nix b/pkgs/games/cbonsai/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with lib; {
> +    description = "grow bonsai trees in your terminal";
> +    homepage    = "https://gitlab.com/jallbrit/cbonsai";
> +    license     = with licenses; [ gpl3 ];
> +    # Most of abuse is free (public domain, GPL2+, WTFPL), however the creator
> +    # of its sfx and music only gave Debian permission to redistribute the
> +    # files. Our friends from Debian thought about it some more:
> +    # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=648272

Hmm… Seems unrelated. Copy paste error?
