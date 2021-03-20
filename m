From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.humanize: 3.1.0 -> 3.2.0
Date: Sat, 20 Mar 2021 12:07:02 +0000
Message-ID: <116957.r616907338@nixpkgs.nixlore.dev>
In-Reply-To: <116957@nixpkgs.nixlore.dev>
References: <116957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116957#pullrequestreview-616907338
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116957#issuecomment-803297267)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116957/results/python38Packages.humanize/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import humanize
>>> humanize.intcomma(12345)
'12,345'
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
