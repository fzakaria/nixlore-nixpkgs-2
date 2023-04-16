From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-two-factor-auth: init at 1.15.1
Date: Sun, 16 Apr 2023 05:45:09 +0000
Message-ID: <225770.r1386686233@nixpkgs.nixlore.dev>
In-Reply-To: <225770@nixpkgs.nixlore.dev>
References: <225770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225770#pullrequestreview-1386686233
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/225770#issuecomment-1510083561)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-225770-2]$ cd results/python311Packages.django-two-factor-auth/lib/python3.11/site-packages/
 ...ew/pr-225770-2/results/python311Packages.django-two-factor-auth/lib/python3.11/site-packages]$ python3.11
Python 3.11.2 (main, Feb  7 2023, 13:52:42) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import two_factor
>>> two_factor.django.VERSION
(3, 2, 18, 'final', 0)
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
