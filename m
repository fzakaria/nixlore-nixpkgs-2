From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arping: 2.21 -> 2.22
Date: Wed, 30 Jun 2021 08:33:24 +0000
Message-ID: <128752.r695845623@nixpkgs.nixlore.dev>
In-Reply-To: <128752@nixpkgs.nixlore.dev>
References: <128752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128752#pullrequestreview-695845623
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/128752#issuecomment-871204076)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-128752]$ sudo ./results/arping/bin/arping -c 1 192.168.1.1
ARPING 192.168.1.1
60 bytes from b4:11:1d:3b:f5:21 (192.168.1.1): index=0 time=454.196 usec

--- 192.168.1.1 statistics ---
1 packets transmitted, 1 packets received,   0% unanswered (0 extra)
rtt min/avg/max/std-dev = 0.454/0.454/0.454/0.000 ms
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
