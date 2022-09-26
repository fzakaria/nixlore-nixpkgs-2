From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scraper: init at 0.13.0
Date: Mon, 26 Sep 2022 06:39:42 +0000
Message-ID: <192977.r1119650664@nixpkgs.nixlore.dev>
In-Reply-To: <192977@nixpkgs.nixlore.dev>
References: <192977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192977#pullrequestreview-1119650664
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/192977#issuecomment-1257549044)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-192977]$ ./results/scraper/bin/scraper -h
Usage: scraper [options] SELECTOR [FILE ...]

Options:
    -H, --html          output HTML of elements
    -I, --inner-html    output inner HTML of elements
    -a, --attr ATTR     output attribute value of elements
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
