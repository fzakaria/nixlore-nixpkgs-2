From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2tf: init at 0.5.0
Date: Thu, 25 Feb 2021 13:56:17 +0000
Message-ID: <114359.r598586317@nixpkgs.nixlore.dev>
In-Reply-To: <114359@nixpkgs.nixlore.dev>
References: <114359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114359#pullrequestreview-598586317
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114359#issuecomment-785894986)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114359]$ ./results/k2tf/bin/k2tf -h
Usage of ./results/k2tf/bin/k2tf:
  -d, --debug                 enable debug output
[...]
ew/pr-114359]$ ./results/k2tf/bin/k2tf -v
k2tf version: dev
```

Looks good to me besides the missing version. But that is not a blocker.
