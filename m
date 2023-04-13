From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Thu, 13 Apr 2023 12:22:29 +0000
Message-ID: <212426.rc1165444029@nixpkgs.nixlore.dev>
In-Reply-To: <212426.patch.8b0eecfb96c5@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev> <212426.patch.8b0eecfb96c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1165444029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jazz2/game.nix b/pkgs/games/jazz2/game.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Open-source Jazz Jackrabbit 2 reimplementation";
> +    homepage = "https://github.com/deathkiller/jazz2-native";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ surfaceflinger ];
> +    platforms = with platforms; linux;

```suggestion
    platforms = platforms.linux;
```
