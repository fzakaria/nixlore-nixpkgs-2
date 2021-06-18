From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gosec: 2.8.0 -> 2.8.1
Date: Fri, 18 Jun 2021 07:26:43 +0000
Message-ID: <127308.r687109085@nixpkgs.nixlore.dev>
In-Reply-To: <127308@nixpkgs.nixlore.dev>
References: <127308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127308#pullrequestreview-687109085
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127308#issuecomment-863821631)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-127308]$ ./results/gosec/bin/gosec -h

gosec - Golang security checker

gosec analyzes Go source code to look for common programming mistakes that
can lead to security problems.

VERSION: 2.8.1
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
