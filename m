From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.9.0 -> 0.10.0
Date: Thu, 27 Oct 2022 15:44:41 +0000
Message-ID: <197995.r1158570951@nixpkgs.nixlore.dev>
In-Reply-To: <197995@nixpkgs.nixlore.dev>
References: <197995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197995#pullrequestreview-1158570951
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/197995#issuecomment-1293728893)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-197995]$ ./results/termscp/bin/termscp --help
Usage: termscp [<positional...>] [-b] [-c] [-D] [-P <password>] [-q] [-t <theme>] [-u] [-T <ticks>] [-v]

where positional can be: 
[...]
```
Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
