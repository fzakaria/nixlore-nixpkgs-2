From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 22:12:16 +0000
Message-ID: <197247.rc1042733070@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042733070
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +
> +```nix
> +# Create a script for running a Fedora 27 VM
> +makeImageTestScript diskImages.fedora27x86_64
> +
> +# Create a script for running an Ubuntu 20.04 VM
> +makeImageTestScript diskImages.ubuntu2004x86_64
> +```

As above.

````suggestion
Create a script for running a Fedora 27 VM:

```nix
makeImageTestScript diskImages.fedora27x86_64
```

Create a script for running an Ubuntu 20.04 VM:

```nix
makeImageTestScript diskImages.ubuntu2004x86_64
```
````
