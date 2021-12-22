From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugrep: 3.3.12 -> 3.4.0
Date: Wed, 22 Dec 2021 11:30:32 +0000
Message-ID: <151711.r838361152@nixpkgs.nixlore.dev>
In-Reply-To: <151711@nixpkgs.nixlore.dev>
References: <151711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151711#pullrequestreview-838361152
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/151711#issuecomment-999500986)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-151711]$ ./results/ugrep/bin/ug --help
Usage: ugrep [OPTIONS] [PATTERN] [-f FILE] [-e PATTERN] [FILE ...]

    -A NUM, --after-context=NUM
            Print NUM lines of trailing context after matching lines.  Places
            a --group-separator between contiguous groups of matches.  See also
            options -B, -C, and -y.
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
