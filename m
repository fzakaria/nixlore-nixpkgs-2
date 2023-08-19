From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 3.0.0 -> 3.1.0
Date: Sat, 19 Aug 2023 10:54:03 +0000
Message-ID: <250015.rc1299171273@nixpkgs.nixlore.dev>
In-Reply-To: <250015.patch.f58f03daea6e@nixpkgs.nixlore.dev>
References: <250015@nixpkgs.nixlore.dev> <250015.patch.f58f03daea6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250015#discussion_r1299171273
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
> @@ -48,6 +49,7 @@ buildPythonPackage rec {
>    '';
>  
>    nativeBuildInputs = [
> +    packaging

Is this required? (I wasn't able to find a direct dependency on this in a build script.)
