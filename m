From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [broken] cmake: fix crash on CC without libc support
Date: Sun, 21 Aug 2022 18:17:25 +0000
Message-ID: <187773.c1221596264@nixpkgs.nixlore.dev>
In-Reply-To: <187773@nixpkgs.nixlore.dev>
References: <187773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187773#issuecomment-1221596264
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost the whole world rebuild:

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      1 pkgs-lib-tests
  31506 x86_64-darwin
  31838 x86_64-linux
```

I'll re-target `staging`.
