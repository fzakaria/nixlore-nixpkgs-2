From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trippy: init at 0.7.0
Date: Wed, 03 May 2023 21:21:52 +0000
Message-ID: <229730.r1411881018@nixpkgs.nixlore.dev>
In-Reply-To: <229730@nixpkgs.nixlore.dev>
References: <229730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229730#pullrequestreview-1411881018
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/229730#issuecomment-1533765868)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-229730]$ ./results/trippy/bin/trip -h
A network diagnostic tool

Usage: trip [OPTIONS] <TARGETS>...

Arguments:
  <TARGETS>...  A space delimited list of hostnames and IPs to trace

Options:
  -m, --mode <MODE>                              Output mode [default: tui] [possible values: tui, stream, pretty, markdown, csv, json]
[...]
```
Looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
