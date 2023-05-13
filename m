From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix cross build with different gcc version
Date: Sat, 13 May 2023 13:44:42 +0000
Message-ID: <231668.c1546656490@nixpkgs.nixlore.dev>
In-Reply-To: <231668@nixpkgs.nixlore.dev>
References: <231668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231668#issuecomment-1546656490
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change is not huge rebuild-wise:

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
     21 x86_64-darwin
    438 x86_64-linux
 ```
