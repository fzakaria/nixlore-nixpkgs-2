From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Fri, 15 Dec 2023 11:04:18 +0000
Message-ID: <167670.rc1427848502@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.a3e0a52de43d@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.a3e0a52de43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1427848502
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -0,0 +1,69 @@
> [...]
> +      mkdir -p $out/sources
> +      cp -r ./* $out/sources/
> +    '';
> +
> +    # After the build the build directory is copied again
> +    # to get the output files.
> +    # We copy the complete build folder, to take care for
> +    # Build tools, building in the source directory, instead of

```suggestion
    # build tools, building in the source directory, instead of
```
