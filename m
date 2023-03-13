From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halp: init at 0.1.0
Date: Mon, 13 Mar 2023 19:24:57 +0000
Message-ID: <220897.r1337793300@nixpkgs.nixlore.dev>
In-Reply-To: <220897@nixpkgs.nixlore.dev>
References: <220897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220897#pullrequestreview-1337793300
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/220897#issuecomment-1466813497)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-220897]$ ./results/halp/bin/halp who
(°ロ°)  checking 'who -v'
(×﹏×)      fail '-v' argument not found.
(°ロ°)  checking 'who -V'
(×﹏×)      fail '-V' argument not found.
(°ロ°)  checking 'who --version'
\(^ヮ^)/ success '--version' argument found!
who (GNU coreutils) 9.1
Packaged by https://nixos.org
Copyright (C) 2022 Free Software                                         cli.py:432
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
