From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 22:16:27 +0000
Message-ID: <197247.rc1042735851@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042735851
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +  image.
> +
> +### Examples
> +
> +```nix
> +# 8G image containing Firefox in addition to the default packages.
> +diskImageFuns.ubuntu2004x86_64 { extraPackages = [ "firefox" ]; size = 8192; }
> +```

````suggestion
8GiB image containing Firefox in addition to the default packages:

```nix
diskImageFuns.ubuntu2004x86_64 { extraPackages = [ "firefox" ]; size = 8192; }
```
````
