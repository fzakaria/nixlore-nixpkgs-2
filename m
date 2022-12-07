From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 22:05:49 +0000
Message-ID: <197247.rc1042728585@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042728585
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +# Build inside a VM with extra memory
> +runInLinuxVM (hello.overrideAttrs (_: { memSize = 1024; }))
> +
> +# Use VM with a disk image (implicitly sets `diskImage`, see `vmTools.createEmptyImage`)
> +runInLinuxVM (hello.overrideAttrs (_: { preVM = createEmptyImage { size = 1024; fullName = "vm-image"; }; }))
> +```
> +
> +<!-- TODO

(nit) We don't have a TODO/FIXME policy, but I have learned to keep FIXME's for posterity and TODO's for oneself. Therefore: finish or leave for posterity.
```suggestion
<!-- FIXME
```
