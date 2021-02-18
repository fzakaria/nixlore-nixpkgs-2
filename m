From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.convertdate: 2.3.0 -> 2.3.1
Date: Thu, 18 Feb 2021 07:44:18 +0000
Message-ID: <113538.r592925545@nixpkgs.nixlore.dev>
In-Reply-To: <113538@nixpkgs.nixlore.dev>
References: <113538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113538#pullrequestreview-592925545
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
...ew/pr-113538/results/python38Packages.convertdate/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from convertdate import french_republican
>>> french_republican.from_gregorian(2014, 10, 31)
(223, 2, 9)
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
