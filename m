From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: init at 1.8.0
Date: Fri, 09 May 2025 10:00:53 +0000
Message-ID: <167076.rc2081357925@nixpkgs.nixlore.dev>
In-Reply-To: <167076.rc2072567743@nixpkgs.nixlore.dev>
References: <167076@nixpkgs.nixlore.dev> <167076.rc2072567743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167076#discussion_r2081357925
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tus-curl-upload.sh b/nixos/tests/tus-curl-upload.sh
> @@ -0,0 +1,50 @@
> +#!/usr/bin/env bash

having the file tus-curl-upload.sh just in nixos/test/ seems messy, maybe create a sub directory nixos/tests/tusd and put everything in there?
