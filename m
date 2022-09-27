From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Tue, 27 Sep 2022 23:18:59 +0000
Message-ID: <193081.rc981804519@nixpkgs.nixlore.dev>
In-Reply-To: <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev> <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#discussion_r981804519
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/portableservice.section.md b/doc/builders/images/portableservice.section.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +The above example will build an squashfs archive image in `result/$pname_$version.raw`. The image will contain the
> +file-system structure as required by the portable service specification, and a sub-set of the nix store with all the
> +dependencies of the two derivations in the `units` list.
> +`units` must be a list of derivations, and their names must be prefixed with the service name ("demo" in this case),
> +otherwise `systemd-portabled` will ignore them.
> +
> +> **_NOTE:_** The `.raw` file extension of the image is required by the portable services specification.

```suggestion
:::{.Note}
The `.raw` file extension of the image is required by the portable services specification.
:::
```
