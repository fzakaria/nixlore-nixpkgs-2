From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 22:12:43 +0000
Message-ID: <197247.rc1042733387@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042733387
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +  * `debian9i386`
> +  * `debian9x86_64`
> +  * `debian10i386`
> +  * `debian10x86_64`
> +
> +### Attributes
> +
> +* `size` (optional, defaults to `4096`). The size of the image, in megabytes.

As above.

```suggestion
* `size` (optional, defaults to `4096`). The size of the image, in MiB.
```
