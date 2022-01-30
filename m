From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Sun, 30 Jan 2022 19:26:15 +0000
Message-ID: <149751.rc795237435@nixpkgs.nixlore.dev>
In-Reply-To: <149751.patch.d59d843f217c@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.patch.d59d843f217c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r795237435
X-GitHub-Login: ius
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

Does that make sense on darwin?

Also I guess it's part of stdenv _if_ it's required, so doesn't need to be listed explicitly.
