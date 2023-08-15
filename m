From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Tue, 15 Aug 2023 17:18:30 +0000
Message-ID: <248581.c1679318710@nixpkgs.nixlore.dev>
In-Reply-To: <248581@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1679318710
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems adding a "dev" output fixes the size problem. Related to https://github.com/FRidh/nixpkgs/commit/7aacf5f93aec2b0bcc5cd9dac04bc8ea27ac49c3

```sh
❯ nix path-info --recursive --closure-size -h ./result
/nix/store/5cfwfnp4capzbjmkkrl7a6shvaghgj3h-xgcc-12.3.0-libgcc   139.1K
/nix/store/748caky83gr4pyrhircvi4llx99ja6z9-libunistring-1.1       1.8M
/nix/store/v5llm7rmipvg487yvgb15q0m2jxrihq3-libidn2-2.3.4          2.1M
/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8          31.1M
/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc    139.1K
/nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib        38.8M
/nix/store/7va4xbql210vrkza199wbxnsal673w44-veilid-0.1.7          61.8M
```
