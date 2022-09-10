From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Sat, 10 Sep 2022 12:34:58 +0000
Message-ID: <189277.rc967646732@nixpkgs.nixlore.dev>
In-Reply-To: <189277@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r967646732
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/systemd-journal-remote/generate-certs.sh b/nixos/tests/common/systemd-journal-remote/generate-certs.sh
> @@ -0,0 +1,29 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz -p minica -i bash

If we still end up using this script somewhere, it should probably drop the shebang, and add a comment describing what packages it expects in $PATH.

If you run the script inside the VM, you can't download a random snapshot of nixpkgs from the internet.
