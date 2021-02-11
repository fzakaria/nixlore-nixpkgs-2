From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.phonenumbers: 8.12.13 -> 8.12.18
Date: Thu, 11 Feb 2021 17:54:32 +0000
Message-ID: <112739.r588833061@nixpkgs.nixlore.dev>
In-Reply-To: <112739@nixpkgs.nixlore.dev>
References: <112739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112739#pullrequestreview-588833061
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112739#issuecomment-777675066)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112739/results/python38Packages.phonenumbers/lib/python3.8/site-packages]$ python
Python 3.8.7 (default, Dec 21 2020, 17:18:55) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import phonenumbers
>>> result = phonenumbers.parse("+442083661177", None)
>>> print(result)
Country Code: 44 National Number: 2083661177
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
