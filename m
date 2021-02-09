From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.icmplib: 2.0.1 -> 2.0.2
Date: Tue, 09 Feb 2021 07:58:20 +0000
Message-ID: <112464.r586263538@nixpkgs.nixlore.dev>
In-Reply-To: <112464@nixpkgs.nixlore.dev>
References: <112464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112464#pullrequestreview-586263538
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112464#issuecomment-775744461)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112464/results/python38Packages.icmplib/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from icmplib import ping
>>> result = ping("192.168.1.1", count=1, interval=1, timeout=2, privileged=False)
>>> print(result.__dict__)
{'_address': '192.168.1.1', '_min_rtt': 0.562, '_avg_rtt': 0.562, '_max_rtt': 0.562, '_packets_sent': 1, '_packets_received': 1}
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
