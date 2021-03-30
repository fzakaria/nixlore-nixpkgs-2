From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] do-agent: 3.9.0 -> 3.9.4
Date: Tue, 30 Mar 2021 11:07:55 +0000
Message-ID: <118044.r624127306@nixpkgs.nixlore.dev>
In-Reply-To: <118044@nixpkgs.nixlore.dev>
References: <118044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118044#pullrequestreview-624127306
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118044#issuecomment-810129838)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-118044]$ ./results/do-agent/bin/do-agent --help
usage: do-agent [<flags>]

Flags:
  -h, --help                    Show context-sensitive help (also try --help-long and --help-man).
      --collector.cpu.info      Enables metric cpu_info
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
