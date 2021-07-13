From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Tue, 13 Jul 2021 22:01:45 +0000
Message-ID: <125350.rc669139778@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.6a0830e7bfb7@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.6a0830e7bfb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r669139778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/tests.nix b/pkgs/servers/typedb/tests.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, typedb }:
> +
> +stdenv.mkDerivation {
> +  name = "typedb-can-start-server-and-console";
> +  meta.timeout = 10;
> +  buildCommand = ''
> +    mkdir "server_data"
> +    mkdir "server_log"

```suggestion
    mkdir server_data server_log
```
