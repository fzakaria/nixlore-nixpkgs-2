From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add update-script
Date: Sat, 16 Jul 2022 17:33:08 +0000
Message-ID: <181127.rc922703150@nixpkgs.nixlore.dev>
In-Reply-To: <181127.rc922610708@nixpkgs.nixlore.dev>
References: <181127@nixpkgs.nixlore.dev> <181127.rc922610708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181127#discussion_r922703150
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/update-script b/pkgs/development/web/bun/update-script
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq gawk
> +# vim:ft=bash

I have seen such things in Python code from a long time ago.

I did a quick research, and there is a vim plugin for it.
