From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netease-music-tui: 0.1.2 -> 0.1.3
Date: Fri, 02 Apr 2021 14:42:56 +0000
Message-ID: <118293.rc606268165@nixpkgs.nixlore.dev>
In-Reply-To: <118293.patch.f2fc3b357295@nixpkgs.nixlore.dev>
References: <118293@nixpkgs.nixlore.dev> <118293.patch.f2fc3b357295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118293#discussion_r606268165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-music-tui/update-cargo-lock.sh b/pkgs/applications/audio/netease-music-tui/update-cargo-lock.sh
> @@ -0,0 +1,18 @@
> +#!/bin/sh

This file should use nix-shell with coreutils, gnugrep, git and cargo.
