From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.ftfy: 5.8 -> 5.9
Date: Thu, 18 Mar 2021 18:26:09 +0000
Message-ID: <112993.r615735637@nixpkgs.nixlore.dev>
In-Reply-To: <112993@nixpkgs.nixlore.dev>
References: <112993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112993#pullrequestreview-615735637
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/112993#issuecomment-802182750)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
ew/pr-112993/results/python38Packages.ftfy/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ftfy
>>> ftfy.fix_encoding("(à¸‡'âŒ£')à¸‡")
"(ง'⌣')ง"
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
