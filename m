From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfrotz: init at 2.52
Date: Thu, 06 Aug 2020 18:48:17 +0000
Message-ID: <94463.rc466616375@nixpkgs.nixlore.dev>
In-Reply-To: <94463.patch.5efc22d2b92a@nixpkgs.nixlore.dev>
References: <94463@nixpkgs.nixlore.dev> <94463.patch.5efc22d2b92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94463#discussion_r466616375
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sfrotz/default.nix b/pkgs/games/sfrotz/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      the use of the SDL libraries. AIFF sound effects and music in MOD and OGG
> +      formats are supported when packaged in Blorb container files or optionally
> +      from individual files.
> +    '';
> +    homepage = "https://davidgriffith.gitlab.io/frotz/";
> +    changelog = "https://gitlab.com/DavidGriffith/frotz/-/raw/${version}/NEWS";
> +    license = licenses.gpl2;
> +    maintainers = with stdenv.lib.maintainers; [ ddelabru ];

```suggestion
    maintainers = with maintainers; [ ddelabru ];
```
Just like you did with license, since you've already opened stdenv.lib.
