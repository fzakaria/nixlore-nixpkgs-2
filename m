From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sil-q: init at 1.5.0
Date: Mon, 13 Jun 2022 08:13:52 +0000
Message-ID: <177331.rc895444222@nixpkgs.nixlore.dev>
In-Reply-To: <177331.rc895234740@nixpkgs.nixlore.dev>
References: <177331@nixpkgs.nixlore.dev> <177331.rc895234740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177331#discussion_r895444222
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sil-q/default.nix b/pkgs/games/sil-q/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ ncurses libX11 ];
> +
> +  # Makefile(s) and config are not top-level.
> +  sourceRoot = "source/src";
> +
> +  prePatch = ''

Will add! What's the reasoning behind this? I guess this applies to the "original" `default.nix` in `sil` as well then.
