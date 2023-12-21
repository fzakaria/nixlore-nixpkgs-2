From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Thu, 21 Dec 2023 22:04:08 +0000
Message-ID: <253179.rc1434548493@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1434548493
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salmon/fetch-pufferfish.patch b/pkgs/by-name/sa/salmon/fetch-pufferfish.patch
> @@ -0,0 +1,66 @@
> +diff --git a/scripts/fetchPufferfish.sh b/scripts/fetchPufferfish.sh
> +index bf2574e0..42582806 100755
> +--- a/scripts/fetchPufferfish.sh
> ++++ b/scripts/fetchPufferfish.sh
> +@@ -1,4 +1,4 @@
> +-#!/bin/bash
> ++#!${bash}/bin/bash

This doesn't seem right: this is not a nix expression and the `bash` environment variable isn't set, so this likely has no effect.
