From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 19:38:06 +0000
Message-ID: <208483.rc1059788307@nixpkgs.nixlore.dev>
In-Reply-To: <208483.rc1059693934@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.rc1059693934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059788307
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/libaes_siv/default.nix b/pkgs/misc/urbit/libaes_siv/default.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, sources, cmake, openssl, enableParallelBuilding ? true }:
> +
> +stdenv.mkDerivation {
> +  name = "libaes_siv";
> +  version = sources.libaes_siv.rev;
> +  src = sources.libaes_siv;

I'm not sure I understand this
