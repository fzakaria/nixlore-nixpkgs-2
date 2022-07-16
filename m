From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add update-script
Date: Sat, 16 Jul 2022 16:19:36 +0000
Message-ID: <181127.rc922696583@nixpkgs.nixlore.dev>
In-Reply-To: <181127.rc922610708@nixpkgs.nixlore.dev>
References: <181127@nixpkgs.nixlore.dev> <181127.rc922610708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181127#discussion_r922696583
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/update-script b/pkgs/development/web/bun/update-script
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq gawk
> +# vim:ft=bash

Mode is for emacs. IDK if vim respects it too
