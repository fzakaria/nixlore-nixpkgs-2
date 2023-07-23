From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Sun, 23 Jul 2023 20:44:20 +0000
Message-ID: <228973.rc1271555766@nixpkgs.nixlore.dev>
In-Reply-To: <228973.rc1263031310@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.rc1263031310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1271555766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/default.nix b/pkgs/games/betterspades/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +    ];
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "Ace of Spades 0.75 client targeted at low end systems";
> +    homepage = "https://github.com/xtreme8000/BetterSpades/";
> +    license = licenses.gpl3;

If there is no mention of plus then it is gpl3Only

```suggestion
    license = licenses.gpl3Only;
```
