From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldef: 0.12.7 -> 0.16.4
Date: Sun, 27 Aug 2023 21:57:36 +0000
Message-ID: <251848.rc1306728692@nixpkgs.nixlore.dev>
In-Reply-To: <251848.rc1306718934@nixpkgs.nixlore.dev>
References: <251848@nixpkgs.nixlore.dev> <251848.rc1306718934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251848#discussion_r1306728692
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqldef/default.nix b/pkgs/development/tools/sqldef/default.nix
> @@ -1,25 +1,30 @@
> [...]
>  
>    meta = with lib; {
>      description = "Idempotent SQL schema management tool";
> -    license = with licenses; [ mit /* for everythnig except parser */  asl20 /* for parser */ ];
> +    license = with licenses; [ mit /* for everything except parser */  asl20 /* for parser */ ];
>      homepage = "https://github.com/k0kubun/sqldef";
> +    changelog = "https://github.com/k0kubun/sqldef/blob/v${version}/CHANGELOG.md";
>      maintainers = with maintainers; [ kgtkr ];

I think there is no single executable:
```diff
/nix/store/8ncyrj6x5ii5s4l430sbhw1yfi8y9z2w-sqldef-0.16.4/
└── bin
    ├── mssqldef
    ├── mysqldef
    ├── psqldef
    └── sqlite3def
```
