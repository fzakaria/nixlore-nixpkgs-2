From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Thu, 03 Aug 2023 04:34:22 +0000
Message-ID: <237892.rc1282631167@nixpkgs.nixlore.dev>
In-Reply-To: <237892.rc1282202409@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev> <237892.rc1282202409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#discussion_r1282631167
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +}:
> +let
> +  inherit (lib.strings) makeLibraryPath;
> +  pharo-sources = fetchurl {
> +    # It is necessary to download from there instead of from the repository because that archive
> +    # also contains artifacts necessary for the bootstrapping.
> +    url = "https://files.pharo.org/vm/pharo-spur64-headless/Linux-x86_64/source/PharoVM-10.0.5-2757766-Linux-x86_64-c-src.zip";
> +    sha256 = "08d04f6jc8kiwkx18ffig7wbjalqfryicxaw3am3kjsxsn2v19cb";

Done.
