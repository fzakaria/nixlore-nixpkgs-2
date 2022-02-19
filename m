From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: `3.0.7` -> `3.0.8`
Date: Sat, 19 Feb 2022 17:45:47 +0000
Message-ID: <160926.c1046070516@nixpkgs.nixlore.dev>
In-Reply-To: <160926@nixpkgs.nixlore.dev>
References: <160926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160926#issuecomment-1046070516
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing to build on `x86_64-darwin` currently, I'll try to debug the issue

```
error: builder for '/nix/store/9zhys4dyc1lcvzakv6spqsbyhk55b0rj-guile-3.0.8.drv' failed with exit code 77;
       last 10 log lines:
       > checking size of unsigned char... 0
       > checking size of short... 0
       > checking size of unsigned short... 0
       > checking size of int... 0
       > checking size of unsigned int... 0
       > checking size of long... 0
       > checking size of unsigned long... 0
       > checking size of size_t... configure: error: in `/private/tmp/nix-build-guile-3.0.8.drv-0/guile-3.0.8':
       > configure: error: cannot compute sizeof (size_t)
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/9zhys4dyc1lcvzakv6spqsbyhk55b0rj-guile-3.0.8.drv'.
```
