From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.13.03 -> 0.13.08
Date: Sat, 18 Dec 2021 21:05:35 +0000
Message-ID: <151225.r835802573@nixpkgs.nixlore.dev>
In-Reply-To: <151225@nixpkgs.nixlore.dev>
References: <151225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151225#pullrequestreview-835802573
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/151225#issuecomment-997281432)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-151225]$ ./results/stress-ng/bin/stress-ng --cpu 4 --io 4 --vm 2 --vm-bytes 128M --fork 4 --timeout 10s
stress-ng: info:  [884664] setting to a 10 second run per stressor
stress-ng: info:  [884664] dispatching hogs: 4 cpu, 4 io, 2 vm, 4 fork
stress-ng: info:  [884664] successful run completed in 10.02s
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
