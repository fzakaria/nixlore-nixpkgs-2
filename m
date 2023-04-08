From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Sat, 08 Apr 2023 19:15:28 +0000
Message-ID: <225220.r1376797426@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#pullrequestreview-1376797426
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, to state the obvious it's a full linux rebuild:

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      1 pkgs-lib-tests
      2 x86_64-darwin
  57773 x86_64-linux
```

Reviewed-by: trofi <trofi@users.noreply.github.com>
