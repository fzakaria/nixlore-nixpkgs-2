From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: package tests to validate binary interop
Date: Wed, 11 May 2022 22:15:34 +0000
Message-ID: <172563.rc870796086@nixpkgs.nixlore.dev>
In-Reply-To: <172563.patch.03651228c4bc@nixpkgs.nixlore.dev>
References: <172563@nixpkgs.nixlore.dev> <172563.patch.03651228c4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172563#discussion_r870796086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/package-tests/prisma.nix b/pkgs/development/node-packages/package-tests/prisma.nix
> @@ -0,0 +1,53 @@
> [...]
> +      exit 1
> +    fi
> +
> +    # Ensure CLI runs
> +    ${prisma}/bin/prisma --help > /dev/null
> +
> +    # Init a new project
> +    ${prisma}/bin/prisma init > /dev/null

```suggestion
    prisma --help > /dev/null

    # Init a new project
    prisma init > /dev/null
```
