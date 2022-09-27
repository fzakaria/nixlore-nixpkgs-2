From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Tue, 27 Sep 2022 23:22:21 +0000
Message-ID: <193081.rc981805942@nixpkgs.nixlore.dev>
In-Reply-To: <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev> <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#discussion_r981805942
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/portableservice.section.md b/doc/builders/images/portableservice.section.md
> @@ -0,0 +1,64 @@
> [...]
> +> **_NOTE:_** The `.raw` file extension of the image is required by the portable services specification.
> +
> +Some other options available are:
> +- `description`, `homepage`: are added to the `/etc/os-release` in the image and are shown by the portable services tooling.
> +   Default to empty values, not added to os-release.
> +- `symlinks`:  a list of attribute sets {object, symlink}. Symlinks will be created  in the root filesystem of the image to
> +   objects in the nix store. Defaults to an empty list.
> +- `contents`: a list of additional derivations to be included in the image nix store, as-is. Defaults to an empty list.

```suggestion
- `contents`: a list of additional derivations to be included in the image Nix store, as-is. Defaults to an empty list.
```
