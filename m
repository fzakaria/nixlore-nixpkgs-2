From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torchvision-bin: 0.9.1 -> 0.10.0
Date: Tue, 14 Sep 2021 12:09:27 +0000
Message-ID: <135874.rc708201898@nixpkgs.nixlore.dev>
In-Reply-To: <135874.patch.60f4fa1efbec@nixpkgs.nixlore.dev>
References: <135874@nixpkgs.nixlore.dev> <135874.patch.60f4fa1efbec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135874#discussion_r708201898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/prefetch.sh b/pkgs/development/python-modules/torchvision/prefetch.sh
> @@ -0,0 +1,35 @@
> +#!/usr/bin/env bash

Please use a nix-shell with all required tools.
