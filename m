From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotp: 2.5.1 -> 2.6.0
Date: Sun, 07 Feb 2021 11:29:11 +0000
Message-ID: <112283.r585003888@nixpkgs.nixlore.dev>
In-Reply-To: <112283@nixpkgs.nixlore.dev>
References: <112283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112283#pullrequestreview-585003888
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112283#issuecomment-774657833)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
ew/pr-112283/results/python38Packages.pyotp/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pyotp
>>> totp = pyotp.TOTP('base32secret3232')
>>> totp.now()
'259465'
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
