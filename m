From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: 3.1.1 -> 3.1.2
Date: Tue, 07 Dec 2021 11:25:08 +0000
Message-ID: <149230.r825141329@nixpkgs.nixlore.dev>
In-Reply-To: <149230@nixpkgs.nixlore.dev>
References: <149230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149230#pullrequestreview-825141329
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/149230#issuecomment-987833541)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-149230]$ ./results/htop/bin/htop -h
htop 3.1.2
(C) 2004-2019 Hisham Muhammad. (C) 2020-2021 htop dev team.
Released under the GNU GPLv2+.

-C --no-color                   Use a monochrome color scheme

[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
