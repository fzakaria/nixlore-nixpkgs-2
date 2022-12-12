From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Mon, 12 Dec 2022 22:24:11 +0000
Message-ID: <131891.rc1046452484@nixpkgs.nixlore.dev>
In-Reply-To: <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r1046452484
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -0,0 +1,48 @@
> +#!/usr/bin/env bash

for shellcheck this could just be `# shellcheck shell=bash`, fixing.
