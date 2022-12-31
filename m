From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-tap: init at 3.3
Date: Sat, 31 Dec 2022 12:45:45 +0000
Message-ID: <207977.r1233353954@nixpkgs.nixlore.dev>
In-Reply-To: <207977@nixpkgs.nixlore.dev>
References: <207977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207977#pullrequestreview-1233353954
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/207977#issuecomment-1368210719)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-207977/results/python310Packages.pytest-tap/lib/python3.10/site-packages]$ python
Python 3.10.9 (main, Dec  6 2022, 18:44:57) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pytest_tap
>>> pytest_tap.__version__
'3.3'
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
