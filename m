From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python3Packages.versiontag: init at 1.2.0
Date: Thu, 02 Sep 2021 09:19:10 +0000
Message-ID: <135668.r744822725@nixpkgs.nixlore.dev>
In-Reply-To: <135668@nixpkgs.nixlore.dev>
References: <135668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135668#pullrequestreview-744822725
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135668#issuecomment-911434791)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135668/results/python38Packages.versiontag/lib/python3.8/site-packages]$ python3
Python 3.8.11 (default, Jun 28 2021, 10:57:31) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import versiontag
>>> print(versiontag.get_version())
versiontag could not determine package version using cwd /nix/store/5lqzgj40fva7hzb6m5ci7yjbxd8vpcqw-python3.8-versiontag-1.2.0/lib/python3.8/site-packages. Returning default: r0.0.0
r0.0.0
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
