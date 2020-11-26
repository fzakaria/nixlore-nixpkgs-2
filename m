From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 11:54:36 +0000
Message-ID: <105026.rc530977479@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530977479
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -35,9 +35,9 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "Command line parser for C++11";
>      homepage = "https://github.com/CLIUtils/CLI11";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = platforms.unix;

This is https://github.com/NixOS/nixpkgs/pull/100478
