From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Mon, 03 Apr 2023 17:11:42 +0000
Message-ID: <224383.rc1156234217@nixpkgs.nixlore.dev>
In-Reply-To: <224383.rc1155555289@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev> <224383.rc1155555289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#discussion_r1156234217
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cdecrypt/default.nix b/pkgs/development/tools/cdecrypt/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +stdenv.mkDerivation rec {

change applied in rebased commit.
