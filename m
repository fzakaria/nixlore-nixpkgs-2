From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Thu, 29 Sep 2022 13:45:50 +0000
Message-ID: <189277.rc983565022@nixpkgs.nixlore.dev>
In-Reply-To: <189277.rc967646732@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev> <189277.rc967646732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r983565022
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/systemd-journal-remote/generate-certs.sh b/nixos/tests/common/systemd-journal-remote/generate-certs.sh
> @@ -0,0 +1,29 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz -p minica -i bash

This script is only here to re-generate the certificates in the future. It's a file for nixpkgs developers, it should not be used in nix code.
