From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sun, 02 Apr 2023 00:04:58 +0000
Message-ID: <221862.rc1155215472@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1155215472
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/update.mjs b/pkgs/applications/editors/pulsar/update.mjs
> @@ -0,0 +1,84 @@
> +#!/usr/bin/env nix-shell
> +/*
> +#!nix-shell -i "node --experimental-fetch" -p nodejs-18_x

is fetch still behind a flag?
