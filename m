From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.24 -> 0.02.25
Date: Mon, 22 Feb 2021 11:32:21 +0000
Message-ID: <113993.r595256042@nixpkgs.nixlore.dev>
In-Reply-To: <113993@nixpkgs.nixlore.dev>
References: <113993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113993#pullrequestreview-595256042
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113993#issuecomment-783308198)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113993]$ ./results/powerstat/bin/powerstat -c -z
Running for 480.0 seconds (48 samples at 10.0 second intervals).
Power measurements will start in 0 seconds time.

  Time    User  Nice   Sys  Idle    IO  Run Ctxt/s  IRQ/s  Watts
^CSummary:
System:   0.00 Watts on average with standard deviation 0.00 
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
