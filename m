From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globe-cli: init at 0.2.0
Date: Mon, 21 Feb 2022 15:48:50 +0000
Message-ID: <161239.r888859232@nixpkgs.nixlore.dev>
In-Reply-To: <161239@nixpkgs.nixlore.dev>
References: <161239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161239#pullrequestreview-888859232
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/161239#issuecomment-1047014090)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-161239-1]$ ./results/globe-cli/bin/globe -h
globe-cli 0.2.0
adamsky <adamsky@enum.space>
Render an ASCII globe in your terminal.

USAGE:
    globe [FLAGS] [OPTIONS]
[...]
```
Looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
