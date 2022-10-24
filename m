From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-sqlite3: init at 0.1.3
Date: Mon, 24 Oct 2022 19:53:00 +0000
Message-ID: <197555.rc1003694071@nixpkgs.nixlore.dev>
In-Reply-To: <197555.patch.00ebdd89472a@nixpkgs.nixlore.dev>
References: <197555@nixpkgs.nixlore.dev> <197555.patch.00ebdd89472a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197555#discussion_r1003694071
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "Guile bindings for the SQLite3 database engine.";

```suggestion
    description = "Guile bindings for the SQLite3 database engine";
```
