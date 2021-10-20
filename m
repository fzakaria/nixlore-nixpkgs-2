From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 1.11.0 -> 1.12.0, add figsoda as a maintainer
Date: Wed, 20 Oct 2021 21:21:18 +0000
Message-ID: <142416.r785007719@nixpkgs.nixlore.dev>
In-Reply-To: <142416@nixpkgs.nixlore.dev>
References: <142416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142416#pullrequestreview-785007719
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/142416#issuecomment-948043369)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-142416]$ ./results/hyperfine/bin/hyperfine 'sleep 0.3'
Benchmark 1: sleep 0.3
  Time (mean ± σ):     308.4 ms ±   4.3 ms    [User: 4.0 ms, System: 3.6 ms]
  Range (min … max):   301.9 ms … 314.6 ms    10 runs
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
