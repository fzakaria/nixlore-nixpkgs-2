From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix cross-compilation
Date: Fri, 23 Apr 2021 21:52:32 +0000
Message-ID: <120448.c825943758@nixpkgs.nixlore.dev>
In-Reply-To: <120448@nixpkgs.nixlore.dev>
References: <120448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120448#issuecomment-825943758
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.ppc64.tmux

Tested building pkgsCross.ppc64.tmux locally, before:
```
checking for setenv... yes
checking for setproctitle... no
checking for strcasestr... yes
checking for strlcat... no
checking for strlcpy... no
checking for strndup... yes
checking for strsep... yes
checking for strtonum... no
checking for working strnlen... yes
checking for working reallocarray... configure: error: in `/build/source':
configure: error: cannot run test program while cross compiling
See `config.log' for more details
builder for '/nix/store/y9crqb3vij8sk2x4fji4z4l2d045w9ki-tmux-3.2-powerpc64-unknown-linux-gnu.drv' failed with exit code 1
error: build of '/nix/store/y9crqb3vij8sk2x4fji4z4l2d045w9ki-tmux-3.2-powerpc64-unknown-linux-gnu.drv' on 'ssh://whitby' failed: builder for '/nix/store/y9crqb3vij8sk2x4fji4z4l2d045w9ki-tmux-3.2-powerpc64-unknown-linux-gnu.drv' failed with exit code 1
builder for '/nix/store/y9crqb3vij8sk2x4fji4z4l2d045w9ki-tmux-3.2-powerpc64-unknown-linux-gnu.drv' failed with exit code 1
error: build of '/nix/store/y9crqb3vij8sk2x4fji4z4l2d045w9ki-tmux-3.2-powerpc64-unknown-linux-gnu.drv' failed
```

After:
```
/nix/store/zn7adyb98w5slcpfrr3gdazsb15l331c-tmux-3.2-powerpc64-unknown-linux-gnu
```

LG!
