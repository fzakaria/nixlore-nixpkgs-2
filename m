From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: 4.2.0 -> 4.2.1
Date: Sun, 22 Aug 2021 07:33:38 +0000
Message-ID: <135217.r735548475@nixpkgs.nixlore.dev>
In-Reply-To: <135217@nixpkgs.nixlore.dev>
References: <135217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135217#pullrequestreview-735548475
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135217#issuecomment-903226958)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135217]$ ./results/ticker/bin/ticker -h
Terminal stock ticker and stock gain/loss tracker

Usage:
  ticker [flags]

Flags:
      --config string       config file (default is $HOME/.ticker.yaml)
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
