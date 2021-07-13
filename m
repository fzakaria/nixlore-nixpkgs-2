From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Tue, 13 Jul 2021 22:01:33 +0000
Message-ID: <125350.rc669139667@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.6a0830e7bfb7@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.6a0830e7bfb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r669139667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/tests.nix b/pkgs/servers/typedb/tests.nix
> @@ -0,0 +1,18 @@
> [...]
> +    mkdir "server_data"
> +    mkdir "server_log"
> +    echo "testing server"
> +    TYPEDB_SERVER_DATA=server_data TYPEDB_SERVER_LOGS=server_log ${typedb}/bin/typedb server --help > /dev/null
> +    echo "testing client"
> +    TYPEDB_SERVER_DATA=server_data TYPEDB_SERVER_LOGS=server_log ${typedb}/bin/typedb console --help > /dev/null
> +    rm -r server_data
> +    rm -r server_log

```suggestion
    rm -r server_data server_log
```
