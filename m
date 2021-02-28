From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.identify: 1.5.14 -> 1.6.1
Date: Sun, 28 Feb 2021 10:17:31 +0000
Message-ID: <114615.r600242457@nixpkgs.nixlore.dev>
In-Reply-To: <114615@nixpkgs.nixlore.dev>
References: <114615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114615#pullrequestreview-600242457
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114615#issuecomment-787428336)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114615/results/python38Packages.identify/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from identify import identify
>>> identify.tags_from_path('/run/current-system/sw/bin/bash')
{'symlink'}
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
