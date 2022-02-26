From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuid: 20211210 -> 20220224
Date: Sat, 26 Feb 2022 08:35:40 +0000
Message-ID: <161937.r894388633@nixpkgs.nixlore.dev>
In-Reply-To: <161937@nixpkgs.nixlore.dev>
References: <161937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161937#pullrequestreview-894388633
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/161937#issuecomment-1051831833)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-161937]$ ./results/cpuid/bin/cpuid 
CPU 0:
   vendor_id = "GenuineIntel"
   version information (1/eax):
      processor type  = primary processor (0)
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
