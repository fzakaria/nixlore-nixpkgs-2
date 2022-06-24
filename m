From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkservice: init at 0.3
Date: Fri, 24 Jun 2022 19:14:34 +0000
Message-ID: <178727.rc906333299@nixpkgs.nixlore.dev>
In-Reply-To: <178727.rc905016513@nixpkgs.nixlore.dev>
References: <178727@nixpkgs.nixlore.dev> <178727.rc905016513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178727#discussion_r906333299
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/chkservice/default.nix b/pkgs/tools/admin/chkservice/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, cmake, ninja, pkg-config, systemd, ncurses, lib }:

In general I think it's a good idea to have multiple lines since it makes future edits easier and git diffs better. For such a leaf package that never gets updated (except treewide changes) it probably doesn't matter at all though.
