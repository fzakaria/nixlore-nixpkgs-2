From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 06:48:59 +0000
Message-ID: <209725.rc1064321800@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064216471@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064216471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064321800
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> +{ config, lib, pkgs, utils, ... }:

[a collection utilities](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix) that doesn't seem to be used here, eg `escapeSystemdExecArgs`
