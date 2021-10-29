From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-kernel: fix strip in cross-compilation
Date: Fri, 29 Oct 2021 03:11:11 +0000
Message-ID: <143539.r792587367@nixpkgs.nixlore.dev>
In-Reply-To: <143539@nixpkgs.nixlore.dev>
References: <143539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143539#pullrequestreview-792587367
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, non-cross is unchanged

```
[nix-shell:~/.cache/nixpkgs-review/pr-143539]$ nix-build ./nixpkgs/ -A pkgsCross.armv7l-hf-multiplatform.linuxPackages_latest.zfs
/nix/store/0ndxyjfblcsapwjcvfqv3kb5aq2w9fa2-zfs-kernel-2.1.1-5.14.15-armv7l-unknown-linux-gnueabihf

[nix-shell:~/.cache/nixpkgs-review/pr-143539]$ nix-build ./nixpkgs/ -A linuxPackages_latest.zfs
this path will be fetched (1.60 MiB download, 4.19 MiB unpacked):
  /nix/store/z611wdgvbfp4z3rwfq00kpbvqk7gx6v1-zfs-kernel-2.1.1-5.14.15
copying path '/nix/store/z611wdgvbfp4z3rwfq00kpbvqk7gx6v1-zfs-kernel-2.1.1-5.14.15' from 'https://cache.nixos.org'...
/nix/store/z611wdgvbfp4z3rwfq00kpbvqk7gx6v1-zfs-kernel-2.1.1-5.14.15
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
