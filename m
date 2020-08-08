From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Sat, 08 Aug 2020 20:07:45 +0000
Message-ID: <94892.rc467499768@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467301930@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467301930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467499768
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, fetchurl, acceptLicense ? false }:

Applied the suggestion 👍 
The way I did it actually allows *both* specifying the config option or overriding the argument so now *everybody*'s happy : )
