From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: revert "dev" output split
Date: Mon, 29 May 2023 11:49:19 +0000
Message-ID: <234788.c1567033803@nixpkgs.nixlore.dev>
In-Reply-To: <234788@nixpkgs.nixlore.dev>
References: <234788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234788#issuecomment-1567033803
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild count should not be too bad:

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
   3124 x86_64-darwin
   6472 x86_64-linux
```
