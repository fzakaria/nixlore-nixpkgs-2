From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotp: 2.4.1 -> 2.5.1
Date: Mon, 01 Feb 2021 13:31:28 +0000
Message-ID: <111558.r580353302@nixpkgs.nixlore.dev>
In-Reply-To: <111558@nixpkgs.nixlore.dev>
References: <111558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111558#pullrequestreview-580353302
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111558#issuecomment-770855194)
- [ ] all depending packages build
- [ ] executables tested on x86_64

```bash
...ew/pr-111558/results/python38Packages.pyotp/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pyotp
>>> totp = pyotp.TOTP('base32secret3232')
>>> totp.now()
'415668'
>>> 
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
