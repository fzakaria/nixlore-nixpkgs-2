From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: reenable pytest-xdist
Date: Sat, 30 Sep 2023 10:25:17 +0000
Message-ID: <258122.c1741734913@nixpkgs.nixlore.dev>
In-Reply-To: <258122@nixpkgs.nixlore.dev>
References: <258122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258122#issuecomment-1741734913
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we make parallel testing at least optional? Because that way testing is way more fun: https://dl.thalheim.io/y5qgkcXBYmnZe0VyOZ3ESQ/20230930-074225.png
> 
> [0001-python3.pkgs.jax-make-parallel-testing-optional.patch.txt](https://github.com/NixOS/nixpkgs/files/12774419/0001-python3.pkgs.jax-make-parallel-testing-optional.patch.txt)

I also disabled tests marked as "slow": 

```
=============== 17482 passed, 2590 skipped in 1233.05s (0:20:33) ===============
```
