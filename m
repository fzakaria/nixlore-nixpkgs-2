From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbonsai: init at 1.0.0
Date: Thu, 04 Mar 2021 12:16:49 +0000
Message-ID: <115062.rc587421796@nixpkgs.nixlore.dev>
In-Reply-To: <115062.rc587409056@nixpkgs.nixlore.dev>
References: <115062@nixpkgs.nixlore.dev> <115062.rc587409056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115062#discussion_r587421796
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cbonsai/default.nix b/pkgs/games/cbonsai/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchFromGitLab, ncurses, pkg-config }:
> +stdenv.mkDerivation rec {
> +  version = "1.0.0";
> +  pname = "cbonsai";
> +  src = fetchFromGitLab {

done :)
