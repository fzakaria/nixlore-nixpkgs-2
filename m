From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Thu, 07 Apr 2022 23:23:23 +0000
Message-ID: <121015.rc845627767@nixpkgs.nixlore.dev>
In-Reply-To: <121015.rc845251916@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.rc845251916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r845627767
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -945,8 +945,41 @@ This runs the strip command on installed binaries and libraries. This removes un
>  
>  ### `patch-shebangs.sh` {#patch-shebangs.sh}
>  
> -This setup hook patches installed scripts to use the full path to the shebang interpreter. A shebang interpreter is the first commented line of a script telling the operating system which program will run the script (e.g `#!/bin/bash`). In Nix, we want an exact path to that interpreter to be used. This often replaces `/bin/sh` with a path in the Nix store.
> +This setup hook patches installed scripts to use Nix store paths to their shebang interpreter as found in the build environment's `PATH`. The [shebang](https://en.wikipedia.org/wiki/Shebang_(Unix)) line tells a Unix-like operating system what interpreter to use to execute the script's contents.
>  
> +::: note

No, it is pandoc syntax, see https://nixos.org/manual/nixpkgs/stable/#ssec-contributing-markup-admonitions
