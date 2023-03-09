From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.squarify: init at 0.4.3
Date: Thu, 09 Mar 2023 09:13:10 +0000
Message-ID: <219899.r1332311539@nixpkgs.nixlore.dev>
In-Reply-To: <219899@nixpkgs.nixlore.dev>
References: <219899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219899#pullrequestreview-1332311539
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/219899#issuecomment-1461557994)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-219899/results/python311Packages.squarify/lib/python3.10/site-packages]$ python
Python 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import squarify
>>> values = [500, 433, 78, 25, 25, 7]
>>> values.sort(reverse=True)
>>> x = 0.
>>> y = 0.
>>> width = 700.
>>> height = 433.
>>> values = squarify.normalize_sizes(values, width, height)
>>> values
[141900.7490636704, 122886.04868913858, 22136.516853932586, 7095.0374531835205, 7095.0374531835205, 1986.6104868913858]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
