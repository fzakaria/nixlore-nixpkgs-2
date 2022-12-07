From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 19:32:52 +0000
Message-ID: <197247.rc1042602545@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042602545
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +* `size`. The disk size, in MiB.
> +* `fullName`. Name that will be written to `${destination}/nix-support/full-name`.
> +* `destination` (optional, default `$out`). Where to write the image files.
> +
> +## `vmTools.runInLinuxVM` {#vm-tools-runInLinuxVM}
> +
> +Run a derivation in a Linux virtual machine (using Qemu/KVM). By default, there is no disk image; the root filesystem is
> +a `tmpfs`, and the nix store is shared with the host (via the 9P protocol). Thus, any pure Nix derivation should run

```suggestion
a `tmpfs`, and the Nix store is shared with the host (via the 9P protocol). Thus, any pure Nix derivation should run
```

Please add a link to an authoritative (and ideally concise concise) definition of 9P, not everyone know what this is.
