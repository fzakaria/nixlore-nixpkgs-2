From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container2wasm: init at 0.4.0
Date: Mon, 02 Oct 2023 20:24:20 +0000
Message-ID: <251219.r1653443453@nixpkgs.nixlore.dev>
In-Reply-To: <251219@nixpkgs.nixlore.dev>
References: <251219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251219#pullrequestreview-1653443453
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/251219#issuecomment-1743698231)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-251219-1]$ ./results/container2wasm/bin/c2w -h
NAME:
   c2w - container to wasm converter

USAGE:
   c2w [options] image-name [output file]
[...]
```
Looks good to me. One issue is the version is not set. Can be fixed with the first update.
```bash
ew/pr-251219-1]$ ./results/container2wasm/bin/c2w -v
c2w version <unknown>
```
