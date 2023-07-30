From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Sun, 30 Jul 2023 21:21:26 +0000
Message-ID: <245971.rc1278620151@nixpkgs.nixlore.dev>
In-Reply-To: <245971.rc1278619007@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev> <245971.rc1278619007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#discussion_r1278620151
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gog-downloader/default.nix b/pkgs/tools/games/gog-downloader/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl, makeWrapper, lib, php }:

It's not necessary, but since we are reviewing, we know how things should be done in `nixpkgs`. Not everything is perfect, but we try our best to fix things piece by piece and avoid adding entropy in new PRs.
