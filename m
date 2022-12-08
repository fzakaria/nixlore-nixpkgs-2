From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: 0.3.1 -> 0.3.3
Date: Thu, 08 Dec 2022 09:22:52 +0000
Message-ID: <205000.rc1043113168@nixpkgs.nixlore.dev>
In-Reply-To: <205000.patch.dad9a896c9b7@nixpkgs.nixlore.dev>
References: <205000@nixpkgs.nixlore.dev> <205000.patch.dad9a896c9b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205000#discussion_r1043113168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sccache/default.nix b/pkgs/development/tools/misc/sccache/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config, openssl, Security }:

Why move `stdenv`?
