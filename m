From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation of gfortran failed for riscv64
Date: Tue, 09 May 2023 09:43:14 +0000
Message-ID: <230626.c1539800827@nixpkgs.nixlore.dev>
In-Reply-To: <230626@nixpkgs.nixlore.dev>
References: <230626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230626#issuecomment-1539800827
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I'm seeing

```
libtool.m4: error: problem compiling FC test program
...
checking whether the GNU Fortran compiler is working... no
configure: error: GNU Fortran is not working; please report a bug in http://gcc.gnu.org/bugzilla, attaching /build/build/riscv64-unknown-linux-gnu/libgfortran/config.log
```

Looks like [Bug 85019](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=85019) or [Bug 97692](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=97692). Maybe @amjoseph-nixpkgs ?

Also, it would be nice to have `/build/build/riscv64-unknown-linux-gnu/libgfortran/config.log`.
