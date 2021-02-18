From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.7.6 -> 2.12.8.1
Date: Thu, 18 Feb 2021 07:12:27 +0000
Message-ID: <113552.r592906530@nixpkgs.nixlore.dev>
In-Reply-To: <113552@nixpkgs.nixlore.dev>
References: <113552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113552#pullrequestreview-592906530
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113552#issuecomment-781110376)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113552]$ ./results/calc/bin/calc
C-style arbitrary precision calculator (version 2.12.8.1)
Calc is open software. For license details type:  help copyright
[Type "exit" to exit, or "help" for help.]

; 3i*5
        15i
; 4-5
        -1             start with loglevel set to DEBUG overriding value set in config
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
