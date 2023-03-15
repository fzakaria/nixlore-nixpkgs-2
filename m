From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: use OpenSSL 1.1.x instead of 3.x
Date: Wed, 15 Mar 2023 15:09:55 +0000
Message-ID: <221333.rc1137250560@nixpkgs.nixlore.dev>
In-Reply-To: <221333.patch.8ef95aab402d@nixpkgs.nixlore.dev>
References: <221333@nixpkgs.nixlore.dev> <221333.patch.8ef95aab402d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221333#discussion_r1137250560
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/default.nix b/pkgs/tools/networking/easyrsa/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, openssl, runtimeShell }:
> +{ lib, stdenv, fetchFromGitHub, openssl_1_1, runtimeShell }:

all uses will have to be changed too, changing just this one only breaks eval
