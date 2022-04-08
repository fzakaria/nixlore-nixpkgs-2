From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-valley: add desktop icon and change libGL to libglvnd
Date: Fri, 08 Apr 2022 14:46:22 +0000
Message-ID: <165743.rc846186971@nixpkgs.nixlore.dev>
In-Reply-To: <165743.patch.b7642726f983@nixpkgs.nixlore.dev>
References: <165743@nixpkgs.nixlore.dev> <165743.patch.b7642726f983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165743#discussion_r846186971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-valley/default.nix b/pkgs/applications/graphics/unigine-valley/default.nix
> @@ -1,115 +1,130 @@
> [...]
> +    chmod +x extractor.run
> +    ./extractor.run --target $sourceRoot
> +    runHook postUnpack
> +  '';
> +
> +  patchPhase = ''
> +    runHook prePatch
> +    # Patch ELF files.

```suggestion
    runHook prePatch

    # Patch ELF files.
```

Please keep the empty line after runHook ....
