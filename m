From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobang: init at 0.1.0-alpha.5
Date: Thu, 30 Sep 2021 07:43:11 +0000
Message-ID: <139923.r767504730@nixpkgs.nixlore.dev>
In-Reply-To: <139923@nixpkgs.nixlore.dev>
References: <139923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139923#pullrequestreview-767504730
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/139923#issuecomment-930928305)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-139923]$ ./results/gobang/bin/gobang -h
gobang 0.1.0-alpha.5
A cross-platform TUI database management tool written in Rust

USAGE:
    gobang [OPTIONS]
[...]
```

Change looks good to me. TUI works

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
