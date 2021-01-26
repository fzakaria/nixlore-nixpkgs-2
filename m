From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Tue, 26 Jan 2021 16:45:08 +0000
Message-ID: <110652.rc564663398@nixpkgs.nixlore.dev>
In-Reply-To: <110652.rc563695148@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.rc563695148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r564663398
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, buildGoModule, makeWrapper, runCommand
>  , moreutils, jq, git, zip, rsync, pkg-config, yarn, python2
> -, nodejs-12_x, libsecret, xorg, ripgrep, nettools }:
> +, nodejs-12_x, libsecret, xorg, ripgrep, darwin}:

Never mind, I think I got it 🤦 Rebuilding to test now, then will push up an update
