From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: add data-centric writers
Date: Mon, 16 Oct 2023 07:37:21 +0000
Message-ID: <244835.rc1360236115@nixpkgs.nixlore.dev>
In-Reply-To: <244835.patch.504e42b559d7@nixpkgs.nixlore.dev>
References: <244835@nixpkgs.nixlore.dev> <244835.patch.504e42b559d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244835#discussion_r1360236115
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/data.nix b/pkgs/build-support/writers/data.nix
> @@ -0,0 +1,80 @@
> [...]
> +  #   output :: string: script that takes the $inputFile and write the result into $out
> +  #   nameOrPath :: string: if the name contains a / the files gets written to a sub-folder of $out. The derivation name is the basename of this argument.
> +  #   data :: T: the data that will be converted.
> +  #
> +  # Example:
> +  #   writeJSON = makeDataWriter { input = builtins.toJSON; output = "cp $inputPath $out"; };
> +  #   myConfig = writeJSON "config.json" { hello = "world"; }
> +  #

Where's the user documentation?
This is a new file, but I don't see any code to render this to the manual.
