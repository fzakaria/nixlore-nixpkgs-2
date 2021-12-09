From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.freezegun: fix build
Date: Thu, 09 Dec 2021 22:53:14 +0000
Message-ID: <149920.c990374920@nixpkgs.nixlore.dev>
In-Reply-To: <149920@nixpkgs.nixlore.dev>
References: <149920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149920#issuecomment-990374920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ./maintainers/scripts/rebuild-amount.sh origin/master HEAD
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
     87 x86_64-darwin
   2395 x86_64-linux
```

Should probably go via staging … if I handled that script correctly.
