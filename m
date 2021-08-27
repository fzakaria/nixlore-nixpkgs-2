From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anybadge: init at 1.7.0
Date: Fri, 27 Aug 2021 14:09:28 +0000
Message-ID: <135764.r740564948@nixpkgs.nixlore.dev>
In-Reply-To: <135764@nixpkgs.nixlore.dev>
References: <135764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135764#pullrequestreview-740564948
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135764#issuecomment-907230975)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135764]$ ./results/anybadge/bin/anybadge -h
usage: anybadge [-h] [-l LABEL] -v VALUE [-m VALUE_FORMAT] [-c COLOR] [-p PREFIX] [-s SUFFIX] [-d PADDING] [-lp LABEL_PADDING] [-vp VALUE_PADDING] [-n FONT] [-z FONT_SIZE] [-t TEMPLATE] [-u] [-f FILE] [-o]
                [-r TEXT_COLOR]
                ...

Command line utility to generate .svg badges.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
