From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.20 -> 4.21
Date: Fri, 25 Aug 2023 01:28:03 +0000
Message-ID: <251108.rc1305018525@nixpkgs.nixlore.dev>
In-Reply-To: <251108.rc1304000022@nixpkgs.nixlore.dev>
References: <251108@nixpkgs.nixlore.dev> <251108.rc1304000022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251108#discussion_r1305018525
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell --pure -i bash -p nix cacert git getopt
> +#!nix-shell -I nixpkgs=./. --pure -i bash -p nix cacert git getopt

I've ran it from the top level of the repo as well. I can remove it, thought it would be nice to just pin to the current checkout of nixpkgs. Either way is fine with me
