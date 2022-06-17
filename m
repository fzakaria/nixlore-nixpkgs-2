From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.duckdb-engine: 0.1.8 -> 0.1.9
Date: Fri, 17 Jun 2022 20:34:26 +0000
Message-ID: <177751.rc900486512@nixpkgs.nixlore.dev>
In-Reply-To: <177751.rc897873455@nixpkgs.nixlore.dev>
References: <177751@nixpkgs.nixlore.dev> <177751.rc897873455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177751#discussion_r900486512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
> @@ -11,16 +11,16 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      repo = "duckdb_engine";
>      owner = "Mause";
> -    rev = version;
> -    hash = "sha256-dnm1nveCjrXFjDRykHp39AeVx7sk7Q/XwGn6hxdydT4=";
> +    rev = "refs/tags/${version}";

No, not really. The updater is just adding it. Normally it is not required.
