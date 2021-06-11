From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] act: 0.2.22 -> 0.2.23
Date: Fri, 11 Jun 2021 09:46:04 +0000
Message-ID: <126572.r681650653@nixpkgs.nixlore.dev>
In-Reply-To: <126572@nixpkgs.nixlore.dev>
References: <126572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126572#pullrequestreview-681650653
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/126572#issuecomment-859454252)
- [x] all depending packages build
- [ ] tested on x86_64

```bash
...ew/pr-126572]$ ./results/act/bin/act -h
Run GitHub actions locally by specifying the event name (e.g. `push`) or an action name directly.

Usage:
  act [event name to run]
If no event name passed, will default to "on: push" [flags]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
