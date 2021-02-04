From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.71 -> 21.72
Date: Thu, 04 Feb 2021 12:24:04 +0000
Message-ID: <111901.r583337443@nixpkgs.nixlore.dev>
In-Reply-To: <111901@nixpkgs.nixlore.dev>
References: <111901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111901#pullrequestreview-583337443
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111901#issuecomment-773267071)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-111901]$ ./results/hwinfo/bin/hwinfo --short --cpu
cpu:                                                            
                       Intel Core Processor (Skylake, IBRS), 1608 MHz
                       Intel Core Processor (Skylake, IBRS), 1608 MHz
                       Intel Core Processor (Skylake, IBRS), 1608 MHz
                       Intel Core Processor (Skylake, IBRS), 1608 MHz[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
