From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 26 Nov 2022 05:03:09 +0000
Message-ID: <201859.c1327981364@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1327981364
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After merging all pull requests referenced above I get
```
$ ./maintainers/scripts/rebuild-amount.sh --print HEAD HEAD~
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
     59 x86_64-darwin
    162 x86_64-linux
```
