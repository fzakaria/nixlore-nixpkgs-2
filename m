From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ldaptor: 20.1.1 -> 21.2.0
Date: Mon, 01 Mar 2021 08:46:52 +0000
Message-ID: <114733.r600498688@nixpkgs.nixlore.dev>
In-Reply-To: <114733@nixpkgs.nixlore.dev>
References: <114733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114733#pullrequestreview-600498688
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114733#issuecomment-787768596)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114733/results/python38Packages.ldaptor/lib/python3.8/site-packages]$ python
Python 3.7.10 (default, Feb 16 2021, 02:11:57) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ldaptor
>>> print(ldaptor.__version__)
21.2.0
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
