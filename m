From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pokete: init at 0.7.2
Date: Sat, 18 Jun 2022 19:41:55 +0000
Message-ID: <177894.rc901009278@nixpkgs.nixlore.dev>
In-Reply-To: <177894.patch.42ff489d5393@nixpkgs.nixlore.dev>
References: <177894@nixpkgs.nixlore.dev> <177894.patch.42ff489d5393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177894#discussion_r901009278
X-GitHub-Login: SuperSandro2000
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
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
python is at most darwin+linux or for short unix.
