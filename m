From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Sun, 06 Aug 2023 18:11:14 +0000
Message-ID: <247550.rc1285247679@nixpkgs.nixlore.dev>
In-Reply-To: <247550.patch.a69d70d6bc4d@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.patch.a69d70d6bc4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1285247679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,144 @@
> [...]
> +, tk
> +
> +  # compiled binaries
> +, texliveBinaries
> +  # fixed hashes
> +, texliveFixedHashes
> +  # mirrors
> +, texliveMirrors

The parameters are self-explaining enough.

```suggestion
, texliveBinaries
, texliveFixedHashes
, texliveMirrors
```
