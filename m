From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.inflect: 5.2.0 -> 5.3.0
Date: Wed, 17 Mar 2021 09:17:38 +0000
Message-ID: <116081.r614074837@nixpkgs.nixlore.dev>
In-Reply-To: <116081@nixpkgs.nixlore.dev>
References: <116081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116081#pullrequestreview-614074837
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116081#issuecomment-800924328)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116081/results/python38Packages.inflect/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import inflect
>>> p = inflect.engine()
>>> word = "house"
>>> print("The plural of ", word, " is ", p.plural(word))
The plural of  house  is  houses
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
