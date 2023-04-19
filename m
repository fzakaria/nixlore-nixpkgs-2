From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Wed, 19 Apr 2023 20:30:31 +0000
Message-ID: <226671.c1515339820@nixpkgs.nixlore.dev>
In-Reply-To: <226671@nixpkgs.nixlore.dev>
References: <226671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226671#issuecomment-1515339820
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
davinci-resolve> rewriting symlink /nix/store/sm7rs52pinjfh47iwh7mspnrzp9qv2lw-davinci-resolve-17.4.3/libs/libcrypt.so.1 to be relative to /nix/store/sm7rs52pinjfh47iwh7mspnrzp9qv2lw-davinci-resolve-17.4.3
git/nixpkgs git:(6b5a17c57d4)ls
CONTRIBUTING.md  COPYING  default.nix  doc  flake.nix  lib  maintainers  nixos  pkgs  README.md  result
git/nixpkgs git:(6b5a17c57d4)cd result
nixpkgs/result ls
bin
nixpkgs/result cd bin
result/bin ls
davinci-resolve
result/bin ./davinci-resolve
```

Tried building on `6b5a17c57d424baa3411fae0d321f94f4d85efe3` a commit shortly before #225748 and its working fine..
