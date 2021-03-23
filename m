From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: 0.7.0 -> 0.9.1
Date: Tue, 23 Mar 2021 02:28:38 +0000
Message-ID: <117097.rc599205269@nixpkgs.nixlore.dev>
In-Reply-To: <117097.rc599196990@nixpkgs.nixlore.dev>
References: <117097@nixpkgs.nixlore.dev> <117097.rc599196990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117097#discussion_r599205269
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xh/default.nix b/pkgs/tools/networking/xh/default.nix
> @@ -1,22 +1,30 @@
> -{ stdenv, lib, rustPlatform, fetchFromGitHub, Security }:
> +{ stdenv, lib, openssl, pkg-config, rustPlatform, fetchFromGitHub, Security }:

Done!
