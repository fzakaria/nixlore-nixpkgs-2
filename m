From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 2.12.0 -> 2.12.1
Date: Thu, 05 Nov 2020 12:19:12 +0000
Message-ID: <102857.c722343132@nixpkgs.nixlore.dev>
In-Reply-To: <102857@nixpkgs.nixlore.dev>
References: <102857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102857#issuecomment-722343132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Built on `x86_64-linux`, currently checking if it builds on `aarch64-linux`

```
# file /nix/store/bd8vxj6143439y3djbafrmc31j43d24b-git-lfs-2.12.1/bin/git-lfs
/nix/store/bd8vxj6143439y3djbafrmc31j43d24b-git-lfs-2.12.1/bin/git-lfs: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/by6x4sx9l8i5isvjyicfrbmcpyb1gj9s-glibc-2.32/lib/ld-linux-aarch64.so.1, Go BuildID=Bjo0VgI-SNEKuUPg34dg/vJEpXXYPp03H28uqMyQ3/bKMvV4d9n945KD7LI35Q/FwhFTwqhv5F1XmqVhqsN, stripped
```

LGTM.
