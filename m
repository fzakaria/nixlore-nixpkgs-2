From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.datashader: 0.12.0 -> 0.12.1
Date: Thu, 18 Mar 2021 16:56:25 +0000
Message-ID: <116582.r615647565@nixpkgs.nixlore.dev>
In-Reply-To: <116582@nixpkgs.nixlore.dev>
References: <116582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116582#pullrequestreview-615647565
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116582#issuecomment-802106418)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-116582/results/python38Packages.datashader/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import datashader       
>>> datashader.pandas_version
'1.2.3'
>>> datashader.core
<module 'datashader.core' from '/nix/store/8najrq90zx8gfwdqsl6ymwh8xx8qfqwd-python3.8-datashader-0.12.1/lib/python3.8/site-packages/datashader/core.py'>
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
