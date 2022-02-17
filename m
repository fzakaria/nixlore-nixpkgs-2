From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Thu, 17 Feb 2022 00:01:02 +0000
Message-ID: <149751.rc808555642@nixpkgs.nixlore.dev>
In-Reply-To: <149751.rc795237435@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.rc795237435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r808555642
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -0,0 +1,98 @@
> +{ boost17x
> +, clang
> +, clang-tools
> +, cmake
> +, curl
> +, enablePython ? false
> +, fetchurl
> +, gcc

I have removed both `gcc`, and `clang` from the argument list. You are right, they don't need to be listed explicitly.
