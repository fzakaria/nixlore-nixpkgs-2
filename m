From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuptime: 5.0.1 -> 5.0.2
Date: Sat, 06 Feb 2021 23:21:30 +0000
Message-ID: <112235.r584926385@nixpkgs.nixlore.dev>
In-Reply-To: <112235@nixpkgs.nixlore.dev>
References: <112235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112235#pullrequestreview-584926385
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112235#issuecomment-774558470)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-112235]$ sudo ./results/tuptime/bin/tuptime
System startups:        1  since  12:05:55 PM 02/06/2021
System shutdowns:       0 ok  +  0 bad
System life:            12h 14m 37s

System uptime:          100.0%  =  12h 14m 37s
System downtime:        0.0%  =  0s

Average uptime:         12h 14m 37s
Average downtime:       0s

Current uptime:         12h 14m 37s  since  12:05:55 PM 02/06/2021
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
