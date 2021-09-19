From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: add updateScript
Date: Sun, 19 Sep 2021 21:37:02 +0000
Message-ID: <138547.rc711806597@nixpkgs.nixlore.dev>
In-Reply-To: <138547.patch.98b1f7beaded@nixpkgs.nixlore.dev>
References: <138547@nixpkgs.nixlore.dev> <138547.patch.98b1f7beaded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138547#discussion_r711806597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/update.sh b/pkgs/tools/virtualization/linode-cli/update.sh
> @@ -0,0 +1,23 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl yq-go

gnugrep is missing.
