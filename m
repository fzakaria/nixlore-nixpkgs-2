From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Enable '--with-termlib' & '--with-versioned-symbols'
Date: Tue, 15 Jun 2021 20:49:35 +0000
Message-ID: <126991.rc652140408@nixpkgs.nixlore.dev>
In-Reply-To: <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
References: <126991@nixpkgs.nixlore.dev> <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991#discussion_r652140408
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -173,7 +183,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    passthru = {
> -    ldflags = "-lncurses";
> +    ldflags = "-lncurses -ltinfo";

Totally unsure whether this is appropriate, hopefully someone with more experience can chime in.
