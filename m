From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 19:33:33 +0000
Message-ID: <197247.rc1042603094@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042603094
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +
> +If the build fails and Nix is run with the `-K` option, a script `run-vm` will be left behind in the temporary build
> +directory that allows you to boot into the VM and debug it interactively.
> +
> +### Attributes
> +
> +* `preVM` (optional). Shell command to be evaluated *before* the VM is started (i.e., on the host).
> +* `memSize` (optional, default `512`). The memory size of the VM in megabytes.

```suggestion
* `memSize` (optional, default `512`). The memory size of the VM in MiB.
```

To stay consistent with the unit used above.
