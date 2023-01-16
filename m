From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 16 Jan 2023 05:51:44 +0000
Message-ID: <209770.rc1070861210@nixpkgs.nixlore.dev>
In-Reply-To: <209770.rc1070856408@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.rc1070856408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1070861210
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +        - Supports emoji™️
> +        - vimwiki support
> +        - Basic html support (very simple offline documents in html)
> +        - Syntax highlighting
> +    '';
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ WhiteBlackGoose ];
> +    platforms = platforms.unix;

> Oops, thanks! Is it possible for me to check if it builds on darwin before someone else checks it? Or only with a VM?

Just leave it to @ofborg, the bot that does exactly the job.
