From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: bootstrap-files for third (and final) mips ABI: n32
Date: Sat, 25 Feb 2023 03:42:31 +0000
Message-ID: <188334.c1444977213@nixpkgs.nixlore.dev>
In-Reply-To: <188334@nixpkgs.nixlore.dev>
References: <188334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188334#issuecomment-1444977213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But shouldn't it go in `mips64el-n32`?

Good point!

Would it be possible to put it in `/n32` like this?

```
nixpkgs-tarballs/stdenv-linux/mips64el/n32/97d9c84e1df4397b43ecb39359f1bd003cd44585
```

that way nobody will think that `n32` is an operating system and `mips64el-n32` is a nix-double (like `aarch64-linux`).

If we aren't supposed to have subdirectories below the `/${cpu}/` level I'll change the PR to use `/mips64el-n32/`.
