From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 23:14:46 +0000
Message-ID: <136615.rc706702853@nixpkgs.nixlore.dev>
In-Reply-To: <136615.rc706700869@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.rc706700869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706702853
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vis/default.nix b/pkgs/applications/editors/vis/default.nix
> @@ -1,8 +1,11 @@
>  { lib, stdenv, fetchFromGitHub, pkg-config, makeWrapper, makeDesktopItem
> -, ncurses, libtermkey, lpeg, lua
> +, ncurses, libtermkey, lua
>  , acl ? null, libselinux ? null

can't it be null if not on linux ? doesn't look related to the PR.
