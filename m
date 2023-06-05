From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 12:46:00 +0000
Message-ID: <224366.rc1218024333@nixpkgs.nixlore.dev>
In-Reply-To: <224366.rc1218020191@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.rc1218020191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1218024333
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,68 +1,52 @@
> -{ lib
> -, fetchFromGitHub
> -, python3
> -}:
> +{ lib, runCommand, fetchFromGitHub, rustPlatform, protobuf }:

To be coherent with pname?
But the program/service is ankisyncd, I think folks will look for this name rather than anki-sync-server(-rs) really...
