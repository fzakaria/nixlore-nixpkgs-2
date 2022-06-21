From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hollywood: init at 1.22
Date: Tue, 21 Jun 2022 11:09:14 +0000
Message-ID: <178252.rc902481664@nixpkgs.nixlore.dev>
In-Reply-To: <178252.rc902099527@nixpkgs.nixlore.dev>
References: <178252@nixpkgs.nixlore.dev> <178252.rc902099527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178252#discussion_r902481664
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hollywood/default.nix b/pkgs/applications/misc/hollywood/default.nix
> @@ -0,0 +1,56 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, lib, coreutils, apg, atop, bmon, cmatrix
> +, pygments, moreutils, util-linux, jp2a, man, mplayer, openssh, tree, mlocate
> +, findutils, ccze, ncurses, python3, wget, libcaca, newsboat, rsstail, w3m
> +, ticker, tmux, byobu }:
> +let

Did that
