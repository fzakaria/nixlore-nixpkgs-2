From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 17:00:56 +0000
Message-ID: <257452.rc1342162058@nixpkgs.nixlore.dev>
In-Reply-To: <257452.rc1342153803@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev> <257452.rc1342153803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#discussion_r1342162058
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -53,8 +62,14 @@ buildPythonPackage rec {
>  
>    preCheck = ''
>      export HOME="$(mktemp -d)"
> +    # duckdb directory prevents loading the python module
> +    mv duckdb duckdb.pk

Done, thanks
