From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-exts/ms-dotnettools-csharp: Init at 1.23.2
Date: Wed, 03 Mar 2021 16:50:57 +0000
Message-ID: <100181.rc586589790@nixpkgs.nixlore.dev>
In-Reply-To: <100181.rc582379197@nixpkgs.nixlore.dev>
References: <100181@nixpkgs.nixlore.dev> <100181.rc582379197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100181#discussion_r586589790
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/update-bin-srcs-lib.sh b/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/update-bin-srcs-lib.sh
> @@ -0,0 +1,154 @@
> +#!/usr/bin/env bash

nix-shell shebang added to `update-bin-srcs`. `update-bin-srcs-lib.sh` being a bash function lib sourced by `update-bin-srcs`.
