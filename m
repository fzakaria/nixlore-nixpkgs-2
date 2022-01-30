From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Sun, 30 Jan 2022 19:18:20 +0000
Message-ID: <149751.rc795236554@nixpkgs.nixlore.dev>
In-Reply-To: <149751.patch.d59d843f217c@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.patch.d59d843f217c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r795236554
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +, pkg-config
> +, protobuf
> +, python3 ? null
> +, snappy ? null
> +, stdenv
> +, zlib ? null
> +, zstd ? null
> +}:

From nixpkgs [conventions](https://nixos.org/manual/nixpkgs/stable/#chap-conventions)

_Arguments should be listed in the order they are used, with the exception of lib, which always goes first._
