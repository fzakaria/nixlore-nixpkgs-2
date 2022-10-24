From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-sqlite3: init at 0.1.3
Date: Mon, 24 Oct 2022 19:52:42 +0000
Message-ID: <197555.rc1003693855@nixpkgs.nixlore.dev>
In-Reply-To: <197555.patch.00ebdd89472a@nixpkgs.nixlore.dev>
References: <197555@nixpkgs.nixlore.dev> <197555.patch.00ebdd89472a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197555#discussion_r1003693855
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "Guile bindings for the SQLite3 database engine.";
> +    homepage = "https://notabug.org/guile-sqlite3/guile-sqlite3";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ miangraham ];
> +    platforms = platforms.linux;

```suggestion
    platforms = guile.meta.platforms;
```
It builds for me on darwin.
