From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gosec: 2.7.0 -> 2.8.0
Date: Fri, 28 May 2021 07:31:10 +0000
Message-ID: <124729.r671011001@nixpkgs.nixlore.dev>
In-Reply-To: <124729@nixpkgs.nixlore.dev>
References: <124729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124729#pullrequestreview-671011001
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124729#issuecomment-850212492)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124729]$ ./results/gosec/bin/gosec 

Error: FILE [FILE...] or './...' expected

gosec - Golang security checker

gosec analyzes Go source code to look for common programming mistakes that
can lead to security problems.

VERSION: 2.8.0
GIT TAG: v2.8.0
BUILD DATE: unknown
[...]       
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
