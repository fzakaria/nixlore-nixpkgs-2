From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 18:05:50 +0000
Message-ID: <231127.c1546721924@nixpkgs.nixlore.dev>
In-Reply-To: <231127@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#issuecomment-1546721924
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested, `2d-lines`, `syscall`, `pipe`, `ubgears` and `misc` work fine on my machine. For `shell1` :

```plaintext
########################################################
Shell Scripts (1 concurrent) -- 1 copy
==> "/nix/store/yhiw7scz0w74j73w2ma9718kkvgl2ys6-unixbench-unstable-2023-02-27/libexec/pgms/looper" 60 "/nix/store/yhiw7scz0w74j73w2ma9718kkvgl2ys6-unixbench-unstable-2023-02-27/libexec/pgms/multi.sh" 1 2>&1 >> "/Users/weijiawang/Projects/nixpkgs/unixbench/results/MacBook-Air-de-Weijia.local-2023-05-13-01.log"

#### Pass 1


# COUNT0: 5628
# COUNT1: 60
# COUNT2: lpm
# ERROR: /nix/store/yhiw7scz0w74j73w2ma9718kkvgl2ys6-unixbench-unstable-2023-02-27/libexec/pgms/tst.sh: line 17: sort.61215: Permission denied
/nix/store/yhiw7scz0w74j73w2ma9718kkvgl2ys6-unixbench-unstable-2023-02-27/libexec/pgms/tst.sh: line 18: od.61215: Permission denied
od: sort.61215: No such file or directory
/nix/store/yhiw7scz0w74j73w2ma9718kkvgl2ys6-unixbench-unstable-2023-02-27/libexec/pgms/tst.sh: line 19: wc.61215: Permission denied
grep: sort.61215: No such file or directory
tee: grep.61215: Permission denied
rm: cannot remove 'sort.61215': No such file or directory
rm: cannot remove 'grep.61215': No such file or directory
rm: cannot remove 'od.61215': No such file or directory
rm: cannot remove 'wc.61215': No such file or directory
...
```
