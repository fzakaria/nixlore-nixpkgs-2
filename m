From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.confluent-kafka: ignore broken test
Date: Wed, 02 Aug 2023 23:38:22 +0000
Message-ID: <246753.rc1282505978@nixpkgs.nixlore.dev>
In-Reply-To: <246753@nixpkgs.nixlore.dev>
References: <246753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246753#discussion_r1282505978
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
> @@ -62,6 +62,7 @@ buildPythonPackage rec {
>  
>    disabledTestPaths = [
>      "tests/integration/"
> +    "tests/test_misc.py"

Please open an upstream issue and add a comment linking to it.
