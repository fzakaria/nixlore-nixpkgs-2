From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oracledb: init at 1.2.2
Date: Thu, 23 Feb 2023 08:01:28 +0000
Message-ID: <217491.r1310765191@nixpkgs.nixlore.dev>
In-Reply-To: <217491@nixpkgs.nixlore.dev>
References: <217491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217491#pullrequestreview-1310765191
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/217491#issuecomment-1441332690)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-217491/results/python310Packages.oracledb/lib/python3.10/site-packages]$ python
Python 3.10.9 (main, Dec  6 2022, 18:44:57) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import oracledb                
>>> oracledb.version
'1.2.2'
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
