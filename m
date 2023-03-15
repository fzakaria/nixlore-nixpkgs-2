From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: use OpenSSL 1.1.x instead of 3.x
Date: Wed, 15 Mar 2023 15:22:44 +0000
Message-ID: <221333.rc1137289151@nixpkgs.nixlore.dev>
In-Reply-To: <221333.rc1137250560@nixpkgs.nixlore.dev>
References: <221333@nixpkgs.nixlore.dev> <221333.rc1137250560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221333#discussion_r1137289151
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/default.nix b/pkgs/tools/networking/easyrsa/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, openssl, runtimeShell }:
> +{ lib, stdenv, fetchFromGitHub, openssl_1_1, runtimeShell }:

Ugh, right. I did it slightly different in my overlay so I wasn't paying attention, sorry.
