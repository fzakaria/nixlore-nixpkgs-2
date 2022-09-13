From: "wesleyjrz" <wesleyjrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tym: init at 3.3.0
Date: Tue, 13 Sep 2022 14:15:27 +0000
Message-ID: <176276.rc969687917@nixpkgs.nixlore.dev>
In-Reply-To: <176276.rc962372810@nixpkgs.nixlore.dev>
References: <176276@nixpkgs.nixlore.dev> <176276.rc962372810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176276#discussion_r969687917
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

Well, I think they don't have the makefiles in the repository, just in the releases, I don't know how to generate the necessary files yet, could you help me?
