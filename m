From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 22:11:06 +0000
Message-ID: <197247.rc1042732262@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042732262
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +
> +
> +
> +## `vmTools.runInLinuxImage` {#vm-tools-runInLinuxImage}
> +
> +Like [](#vm-tools-runInLinuxVM), but run the build not using the `stdenv` from the Nix store, but using the tools
> +provided by `/bin`, `/usr/bin`, etc. from the specified filesystem image, which typically is a filesystem containing a
> +non-NixOS Linux distribution.

```suggestion
[FHS](https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard)-based Linux distribution.
```

[I think we should avoid the term *non-NixOS*.](https://discourse.nixos.org/t/should-we-give-a-name-to-nix-on-non-nixos/21020/3)
