From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 12 Nov 2020 05:39:25 +0000
Message-ID: <98541.rc521851688@nixpkgs.nixlore.dev>
In-Reply-To: <98541.patch.f2b81a021ecc@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.patch.f2b81a021ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r521851688
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/print-reexports/main.c b/pkgs/os-specific/darwin/apple-sdk/print-reexports/main.c
> @@ -0,0 +1,129 @@
> +#include <stdio.h>

Can we add a small synposis as a comment what `print-reexports` is supposed to do? And why it's needed?
