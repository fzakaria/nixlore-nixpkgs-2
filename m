From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Mon, 12 Aug 2024 22:59:45 +0000
Message-ID: <163583.rc1714454447@nixpkgs.nixlore.dev>
In-Reply-To: <163583.r2234156046@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.r2234156046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1714454447
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix b/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix
> @@ -0,0 +1,103 @@
> +# This tool can be used to convert as set of derivation containing haxe dependncies (as from haxe-packages.nix) to use version specified in an hmm.json file, used by certain project to lock inputs.
> +# To update (or initiate it) for a package:
> +# 1. copy the hmm.json file in the package folder
> +# 2. run update_hmm_hashes.py (you will to have nix-prefetch-git in the PATH, which is packaged in nixpkgs under the same name).
> +#    It take as argument a path to the hmm.json file, and a path to an output json file that contains the hashes for the dependancies (usually named hashes.json)

The documentation should go above line 13 and have `/**` style, since that will get rendered on https://noogle.dev!

See for instance https://noogle.dev/f/pkgs/compressDrvWeb
