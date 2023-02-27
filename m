From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.mocket: 3.10.9 -> 3.11.0
Date: Mon, 27 Feb 2023 11:45:28 +0000
Message-ID: <217295.rc1118631642@nixpkgs.nixlore.dev>
In-Reply-To: <217295.rc1115044879@nixpkgs.nixlore.dev>
References: <217295@nixpkgs.nixlore.dev> <217295.rc1115044879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217295#discussion_r1118631642
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
> @@ -1,62 +1,72 @@
> [...]
>    SKIP_TRUE_HTTP = true;
> -  pytestFlagsArray = [
> +
> +  disabledTestPaths = [
>      # Requires a live Redis instance
> -    "--ignore=tests/main/test_redis.py"
> +    "tests/main/test_redis.py"
>    ] ++ lib.optionals (pythonOlder "3.8") [

Thanks, removed.
