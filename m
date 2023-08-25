From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.20 -> 4.21
Date: Fri, 25 Aug 2023 05:45:00 +0000
Message-ID: <251108.rc1305171693@nixpkgs.nixlore.dev>
In-Reply-To: <251108.rc1304000022@nixpkgs.nixlore.dev>
References: <251108@nixpkgs.nixlore.dev> <251108.rc1304000022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251108#discussion_r1305171693
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell --pure -i bash -p nix cacert git getopt
> +#!nix-shell -I nixpkgs=./. --pure -i bash -p nix cacert git getopt

Please remove. I don't want to force the user to use that. If anyone wants to run bleeding edge, they should define that in their local NixOS config.
