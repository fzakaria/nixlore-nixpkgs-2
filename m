From: "wesleyjrz" <wesleyjrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tym: init at 3.3.0
Date: Sun, 04 Sep 2022 23:25:05 +0000
Message-ID: <176276.rc962383775@nixpkgs.nixlore.dev>
In-Reply-To: <176276.rc962372810@nixpkgs.nixlore.dev>
References: <176276@nixpkgs.nixlore.dev> <176276.rc962372810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176276#discussion_r962383775
X-GitHub-Login: wesleyjrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tym/default.nix b/pkgs/applications/terminal-emulators/tym/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchurl, pkg-config, gtk3, vte, lua5_3, pcre2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tym";
> +  version = "3.3.0";
> +
> +  src = fetchurl {

I think it's possible, I tried it but I wasn't sure how to make it works, but now I think I can fix this. Should I send a new commit or just amend and force push?
