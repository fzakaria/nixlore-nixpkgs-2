From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pokete: init at 0.7.2
Date: Sun, 19 Jun 2022 09:35:02 +0000
Message-ID: <177894.rc901076664@nixpkgs.nixlore.dev>
In-Reply-To: <177894.rc901076112@nixpkgs.nixlore.dev>
References: <177894@nixpkgs.nixlore.dev> <177894.rc901076112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177894#discussion_r901076664
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pokete/default.nix b/pkgs/games/pokete/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A terminal based Pokemon like game";
> +    homepage = "https://lxgr-linux.github.io/pokete";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.unix;

I think it should be platforms.all, because it defaults to none. From https://nixos.org/manual/nixpkgs/stable/index.html#var-meta-platforms

> If no platform is specified, the package does not have prebuilt binaries
