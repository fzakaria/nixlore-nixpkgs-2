From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyper: init at 0.2.5
Date: Fri, 27 Aug 2021 07:55:01 +0000
Message-ID: <135715.r740241931@nixpkgs.nixlore.dev>
In-Reply-To: <135715@nixpkgs.nixlore.dev>
References: <135715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135715#pullrequestreview-740241931
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits g1uidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135715#issuecomment-907003040)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135715]$ ./results/ttyper/bin/ttyper -h
ttyper 0.2.5
Terminal-based typing test.

USAGE:
    ttyper [FLAGS] [OPTIONS] [contents]
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
