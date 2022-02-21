From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writedisk: init at 1.2.0
Date: Mon, 21 Feb 2022 16:08:34 +0000
Message-ID: <161230.r888882277@nixpkgs.nixlore.dev>
In-Reply-To: <161230@nixpkgs.nixlore.dev>
References: <161230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161230#pullrequestreview-888882277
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/161230#issuecomment-1047030581)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-161230]$ ./results/writedisk/bin/writedisk 
error: The following required arguments were not provided:
    <input>
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
