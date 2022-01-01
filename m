From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormar: init at 0.10.23
Date: Sat, 01 Jan 2022 15:42:16 +0000
Message-ID: <152630.r842343869@nixpkgs.nixlore.dev>
In-Reply-To: <152630@nixpkgs.nixlore.dev>
References: <152630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152630#pullrequestreview-842343869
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/152630#issuecomment-1003574808)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-152630/results/python38Packages.ormar/lib/python3.8/site-packages]$ python
Python 3.8.12 (default, Aug 30 2021, 16:42:10) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ormar         
>>> ormar.version()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
TypeError: version() missing 1 required positional argument: 'distribution_name'
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
