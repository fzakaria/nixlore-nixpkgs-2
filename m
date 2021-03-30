From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpu-x: 4.0.1 -> 4.2.0
Date: Tue, 30 Mar 2021 15:18:03 +0000
Message-ID: <118039.r624394428@nixpkgs.nixlore.dev>
In-Reply-To: <118039@nixpkgs.nixlore.dev>
References: <118039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118039#pullrequestreview-624394428
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118039#issuecomment-810346060)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118039]$ ./results/cpu-x/bin/cpu-x 
Your GPU vendor is unknown: Red Hat, Inc. (0x1B36)
Your CPU socket is not present in the database ==> Intel Core Processor (Skylake, IBRS), codename: Unknown Yonah
CPU-X:core.c:1527: failed to retrieve motherboard information (fallback mode)
CPU-X:core.c:1611: failed to retrieve CPU temperature (fallback mode)
CPU-X:core.c:1637: failed to retrieve CPU voltage (fallback mode)
Driver for GPU 0 doesn't report frequencies
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
