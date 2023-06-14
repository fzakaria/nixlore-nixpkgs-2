From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 14 Jun 2023 16:09:11 +0000
Message-ID: <237439.rc1229866259@nixpkgs.nixlore.dev>
In-Reply-To: <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1229866259
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -47,6 +47,11 @@
>  /pkgs/build-support/setup-hooks/auto-patchelf.py @layus
>  /pkgs/pkgs-lib                                   @infinisil
>  
> +# Unit directories
> +/pkgs/top-level/unit-files.nix                   @infinisil @roberth
> +/pkgs/unit/Readme.md                             @infinisil @roberth

```suggestion
/pkgs/unit/README.md                             @infinisil @roberth
```

for consistency and because it's the standard
