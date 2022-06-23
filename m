From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkservice: init at 0.3
Date: Thu, 23 Jun 2022 13:39:10 +0000
Message-ID: <178727.rc905035068@nixpkgs.nixlore.dev>
In-Reply-To: <178727.rc905016513@nixpkgs.nixlore.dev>
References: <178727@nixpkgs.nixlore.dev> <178727.rc905016513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178727#discussion_r905035068
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/chkservice/default.nix b/pkgs/tools/admin/chkservice/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, cmake, ninja, pkg-config, systemd, ncurses, lib }:

The formatting of Nix code in Nixpkgs is, rightfully so, the subject of [much ongoing debate](https://github.com/NixOS/rfcs/pull/101).
