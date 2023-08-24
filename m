From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.20 -> 4.21
Date: Thu, 24 Aug 2023 13:24:02 +0000
Message-ID: <251108.rc1304319940@nixpkgs.nixlore.dev>
In-Reply-To: <251108.rc1304000022@nixpkgs.nixlore.dev>
References: <251108@nixpkgs.nixlore.dev> <251108.rc1304000022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251108#discussion_r1304319940
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell --pure -i bash -p nix cacert git getopt
> +#!nix-shell -I nixpkgs=./. --pure -i bash -p nix cacert git getopt

> does this work because update scripts are always executed from the nixpkgs root?

 I don't know about others, but I intended this one to be run from the toplevel directory.
