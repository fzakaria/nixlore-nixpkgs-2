From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catnip: init at 1.8.0
Date: Tue, 30 May 2023 10:38:17 +0000
Message-ID: <234915.r1450634320@nixpkgs.nixlore.dev>
In-Reply-To: <234915@nixpkgs.nixlore.dev>
References: <234915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234915#pullrequestreview-1450634320
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/234915#issuecomment-1568197617)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-234915]$ ./results/catnip/bin/catnip -h
catnip - Continuous Automatic Terminal Number Interpretation Printer
https://github.com/noriah/catnip

  Usage:
    catnip [list-backends|list-devices]
[...]
```

Looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
