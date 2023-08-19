From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 3.0.0 -> 3.1.0
Date: Sat, 19 Aug 2023 12:24:58 +0000
Message-ID: <250015.rc1299180448@nixpkgs.nixlore.dev>
In-Reply-To: <250015.rc1299171273@nixpkgs.nixlore.dev>
References: <250015@nixpkgs.nixlore.dev> <250015.rc1299171273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250015#discussion_r1299180448
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
> @@ -48,6 +49,7 @@ buildPythonPackage rec {
>    '';
>  
>    nativeBuildInputs = [
> +    packaging

https://github.com/snowflakedb/snowflake-connector-python/blob/1380e41cd2088f0c83af0cf45010d68aac96b366/setup.cfg#L55C9-L55C9
