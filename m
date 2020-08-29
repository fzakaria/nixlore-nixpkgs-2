From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2: 1.0.6 -> 1.0.8
Date: Sat, 29 Aug 2020 19:36:13 +0000
Message-ID: <94969.c683333451@nixpkgs.nixlore.dev>
In-Reply-To: <94969@nixpkgs.nixlore.dev>
References: <94969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94969#issuecomment-683333451
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks a lot better now:

```
…
post-installation fixup
Patching '/nix/store/63hsj1vlibwzwfcq1cm1ph0jj3hbbbs1-bzip2-1.0.6.0.1-dev/lib/pkgconfig/bzip2.pc' includedir to output /nix/store/63hsj1vlibwzwfcq1cm1ph0jj3hbbbs1-bzip2-1.0.6.0.1-dev
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/cb05xkqizid3qfwba1fxy6rr62dspn9b-bzip2-1.0.6.0.1-bin/bin
patching script interpreter paths in /nix/store/cb05xkqizid3qfwba1fxy6rr62dspn9b-bzip2-1.0.6.0.1-bin
/nix/store/cb05xkqizid3qfwba1fxy6rr62dspn9b-bzip2-1.0.6.0.1-bin/bin/bzmore: interpreter directive changed from "/bin/sh" to "/nix/store/q1vgix0ybvih2dz98ifxzpyfj2fy8hfi-bash-4.4-p23/bin/sh"
/nix/store/cb05xkqizid3qfwba1fxy6rr62dspn9b-bzip2-1.0.6.0.1-bin/bin/bzgrep: interpreter directive changed from "/bin/sh" to "/nix/store/q1vgix0ybvih2dz98ifxzpyfj2fy8hfi-bash-4.4-p23/bin/sh"
/nix/store/cb05xkqizid3qfwba1fxy6rr62dspn9b-bzip2-1.0.6.0.1-bin/bin/bzdiff: interpreter directive changed from "/bin/sh" to "/nix/store/q1vgix0ybvih2dz98ifxzpyfj2fy8hfi-bash-4.4-p23/bin/sh"
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/63hsj1vlibwzwfcq1cm1ph0jj3hbbbs1-bzip2-1.0.6.0.1-dev/lib
patching script interpreter paths in /nix/store/63hsj1vlibwzwfcq1cm1ph0jj3hbbbs1-bzip2-1.0.6.0.1-dev
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/lzq29qn1j0y8icf473lsmwx06ifvbvq3-bzip2-1.0.6.0.1/lib
patching script interpreter paths in /nix/store/lzq29qn1j0y8icf473lsmwx06ifvbvq3-bzip2-1.0.6.0.1
gzipping man pages under /nix/store/pm6dq1w7wyadsfzba3yfpf4fd278i9ql-bzip2-1.0.6.0.1-man/share/man/
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/pm6dq1w7wyadsfzba3yfpf4fd278i9ql-bzip2-1.0.6.0.1-man
/nix/store/cb05xkqizid3qfwba1fxy6rr62dspn9b-bzip2-1.0.6.0.1-bin

nix-build . -A bzip2 1598.73s user 282.17s system 266% cpu 11:45.32 total
```
