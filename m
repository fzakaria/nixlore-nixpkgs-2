From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: 0.3.1 -> 0.3.3
Date: Thu, 08 Dec 2022 15:25:14 +0000
Message-ID: <205000.rc1043480914@nixpkgs.nixlore.dev>
In-Reply-To: <205000.rc1043113168@nixpkgs.nixlore.dev>
References: <205000@nixpkgs.nixlore.dev> <205000.rc1043113168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205000#discussion_r1043480914
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sccache/default.nix b/pkgs/development/tools/misc/sccache/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config, openssl, Security }:

The [documented convention](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax) is to sort in the order used with the exception of lib
