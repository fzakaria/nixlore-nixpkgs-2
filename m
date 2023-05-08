From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sql-simple-pool: fix typo
Date: Mon, 08 May 2023 16:31:46 +0000
Message-ID: <230725.rc1187646411@nixpkgs.nixlore.dev>
In-Reply-To: <230725.patch.cfda7446e131@nixpkgs.nixlore.dev>
References: <230725@nixpkgs.nixlore.dev> <230725.patch.cfda7446e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230725#discussion_r1187646411
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -274039,7 +274039,7 @@ self: {
>           base data-default-class monad-control resource-pool sql-simple text
>           time
>         ];
> -       description = "conection pool for sql-simple";
> +       description = "connection pool for sql-simple";

```suggestion
       description = "Connection pool for sql-simple";
```
