From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 19:34:27 +0000
Message-ID: <197247.rc1042603784@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042603784
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +directory that allows you to boot into the VM and debug it interactively.
> +
> +### Attributes
> +
> +* `preVM` (optional). Shell command to be evaluated *before* the VM is started (i.e., on the host).
> +* `memSize` (optional, default `512`). The memory size of the VM in megabytes.
> +* `diskImage` (optional). A file system image to be attached to `/dev/sda` (Note that currently we expect the image to
> +  contain a filesystem, not a full disk image with a partition table etc).

```suggestion
* `diskImage` (optional). A file system image to be attached to `/dev/sda`. Note that currently we expect the image to
  contain a filesystem, not a full disk image with a partition table etc.
```

Avoid sentences in parentheses, especially if they are important to know.
