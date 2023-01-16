From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 16 Jan 2023 05:43:22 +0000
Message-ID: <209770.rc1070857722@nixpkgs.nixlore.dev>
In-Reply-To: <209770.rc1070856408@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.rc1070856408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1070857722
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

The logs show the opposite: https://logs.nix.ci/?attempt_id=ad66df05-df39-409a-b0ed-a01442b7d0e9&key=nixos%2Fnixpkgs.209770
