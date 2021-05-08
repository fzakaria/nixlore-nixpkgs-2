From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbadger: init at 11.5
Date: Sat, 08 May 2021 17:58:40 +0000
Message-ID: <122222.rc628778376@nixpkgs.nixlore.dev>
In-Reply-To: <122222.patch.e6d63982d906@nixpkgs.nixlore.dev>
References: <122222@nixpkgs.nixlore.dev> <122222.patch.e6d63982d906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122222#discussion_r628778376
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, perlPackages, buildPerlPackage, fetchFromGitHub, which, bzip2 }:
> +buildPerlPackage rec {
> +    pname = "pgbadger";

Hmm, 4 spaces vs 2 is a bit unconventional in nixpkgs?
