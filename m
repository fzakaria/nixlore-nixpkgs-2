From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add phpExtensions{ssh2,msgpack}
Date: Sun, 12 Mar 2023 19:18:48 +0000
Message-ID: <220814.rc1133309203@nixpkgs.nixlore.dev>
In-Reply-To: <220814.patch.7953ef015a02@nixpkgs.nixlore.dev>
References: <220814@nixpkgs.nixlore.dev> <220814.patch.7953ef015a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220814#discussion_r1133309203
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
> @@ -0,0 +1,21 @@
> +{ buildPecl, lib, pkgs }:

I'm wondering if it wouldn't possible to pass `libssh2` instead of passing `pkgs`.
