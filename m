From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: init at 0.0.46
Date: Mon, 26 Sep 2022 07:57:26 +0000
Message-ID: <192913.r1119756611@nixpkgs.nixlore.dev>
In-Reply-To: <192913@nixpkgs.nixlore.dev>
References: <192913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192913#pullrequestreview-1119756611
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/192913#issuecomment-1257642332)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-192913]$ ./results/ruff/bin/ruff 
error: The following required arguments were not provided:
    <FILES>...

USAGE:
    ruff [OPTIONS] <FILES>...
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
