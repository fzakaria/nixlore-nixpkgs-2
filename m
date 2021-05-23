From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettercap: 2.31.0 -> 2.31.1
Date: Sun, 23 May 2021 09:23:37 +0000
Message-ID: <124107.r666247087@nixpkgs.nixlore.dev>
In-Reply-To: <124107@nixpkgs.nixlore.dev>
References: <124107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124107#pullrequestreview-666247087
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124107#issuecomment-846530005)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124107]$ sudo ./results/bettercap/bin/bettercap 
bettercap v2.31.1 (built for linux amd64 with go1.16.4) [type 'help' for a list of commands]

192.168.1.0/24 > 192.168.1.197  » [11:15:56] [sys.log] [inf] gateway monitor started ...
192.168.1.0/24 > 192.168.1.197  » ^C
Are you sure you want to quit this session? y/n
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
