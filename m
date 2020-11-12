From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 12 Nov 2020 08:01:37 +0000
Message-ID: <98541.rc521904314@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc521851688@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc521851688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r521904314
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/print-reexports/main.c b/pkgs/os-specific/darwin/apple-sdk/print-reexports/main.c
> @@ -0,0 +1,129 @@
> +#include <stdio.h>

Added a comment.

More generally, I don't know if this approach to cross-linking is desirable or feasible long term. I'll likely revisit it when working on arm64 support.
