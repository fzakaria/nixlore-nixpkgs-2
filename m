From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: drop an option that seems no longer supported
Date: Tue, 19 Jan 2021 19:46:38 +0000
Message-ID: <109996.rc560439744@nixpkgs.nixlore.dev>
In-Reply-To: <109996.rc560418978@nixpkgs.nixlore.dev>
References: <109996@nixpkgs.nixlore.dev> <109996.rc560418978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109996#discussion_r560439744
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gperftools/default.nix b/pkgs/development/libraries/gperftools/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin

OK, I'd fix all the places in this file at once.  Can you link the deprecation?
