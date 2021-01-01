From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenukum: init at 0.3.5
Date: Fri, 01 Jan 2021 00:44:17 +0000
Message-ID: <106674.rc550712454@nixpkgs.nixlore.dev>
In-Reply-To: <106674.patch.ac47ac9cb72b@nixpkgs.nixlore.dev>
References: <106674@nixpkgs.nixlore.dev> <106674.patch.ac47ac9cb72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106674#discussion_r550712454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freenukum/default.nix b/pkgs/games/freenukum/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    install -Dm644 "${desktopItem}/share/applications/"* -t $out/share/applications/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Clone of the original Duke Nukum 1 Jump'n Run game";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ _0x4A6F ];
> +    platforms = platforms.unix;

```suggestion
```

Set by buildRustPackage.
