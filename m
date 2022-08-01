From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 21:34:56 +0000
Message-ID: <181723.rc934937630@nixpkgs.nixlore.dev>
In-Reply-To: <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r934937630
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    boost
> +    fmt_8
> +    fuse3
> +    jemalloc
> +    libarchive
> +    lz4
> +    zstd
> +    xxHash

Did you want to keep them sorted alphabetically? (It doesn't really matter but it's very close so I think it was intentional...?)

```suggestion
    xxHash
    zstd
```
