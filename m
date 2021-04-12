From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Mon, 12 Apr 2021 18:12:17 +0000
Message-ID: <118906.c818020714@nixpkgs.nixlore.dev>
In-Reply-To: <118906@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906#issuecomment-818020714
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mostly alphabetically sorting nits.

Applied a liberal dose of `perl -ne 'if (/(^.*inherit )([^;]+)(;.*)/) { @s=split / /, $2; @s=sort @s; $s=join " ", @s; print $1, $s, $3, "\n" } else { print }' pkgs/os-specific/darwin/apple-sdk/frameworks.nix > pkgs/os-specific/darwin/apple-sdk/frameworks_sorted.nix` (wasn't sure how to mass pull your suggestions other than by committing and pulling the branch down, and that seemed like a lot of work)
