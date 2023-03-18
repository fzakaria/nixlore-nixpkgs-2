From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 12:13:02 +0000
Message-ID: <221229.rc1141008434@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1140988671@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1140988671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1141008434
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,265 @@
> -{ stdenv
> -, buildPythonApplication
> -, lib
> -, python
> -, fetchurl
> +{ lib

Done. Is there a linter that catches this which I should be running?
