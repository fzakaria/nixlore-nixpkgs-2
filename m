From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: allow enabling framework on darwin
Date: Sat, 04 Mar 2023 10:05:02 +0000
Message-ID: <208636.rc1125432526@nixpkgs.nixlore.dev>
In-Reply-To: <208636.rc1123123282@nixpkgs.nixlore.dev>
References: <208636@nixpkgs.nixlore.dev> <208636.rc1123123282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208636#discussion_r1125432526
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -41,6 +42,7 @@
>  , stripBytecode ? true
>  , includeSiteCustomize ? true
>  , static ? stdenv.hostPlatform.isStatic
> +, enableFramework ? false

The configure flag being `--enable-framework`, I guess `enableFramework` is more direct.
