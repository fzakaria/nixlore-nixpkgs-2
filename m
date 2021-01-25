From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Mon, 25 Jan 2021 12:44:14 +0000
Message-ID: <110652.rc563695148@nixpkgs.nixlore.dev>
In-Reply-To: <110652.patch.c841fa4908cb@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.patch.c841fa4908cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r563695148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, buildGoModule, makeWrapper, runCommand
>  , moreutils, jq, git, zip, rsync, pkg-config, yarn, python2
> -, nodejs-12_x, libsecret, xorg, ripgrep, nettools }:
> +, nodejs-12_x, libsecret, xorg, ripgrep, darwin}:

Please do not input darwin directly but inherit the frameworks and packages you need.
