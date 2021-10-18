From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.versionfinder: use pytestCheckHook
Date: Mon, 18 Oct 2021 06:48:04 +0000
Message-ID: <141949.r781643408@nixpkgs.nixlore.dev>
In-Reply-To: <141949@nixpkgs.nixlore.dev>
References: <141949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141949#pullrequestreview-781643408
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/141949#issuecomment-945409551)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-141949]$ cd results/python38Packages.versionfinder/lib/python3.8/site-packages
...ew/pr-141949/results/python38Packages.versionfinder/lib/python3.8/site-packages]$ python
Python 3.8.11 (default, Jun 28 2021, 10:57:31) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from versionfinder import VersionFinder
>>> vf = VersionFinder('pip')
>>> vf.find_package_version()
VersionInfo(git_commit=None, git_is_dirty=None, git_remotes=None, git_tag=None, pip_requirement=None, pip_url=None, pip_version=None, pkg_resources_url=None, pkg_resources_version=None)
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
