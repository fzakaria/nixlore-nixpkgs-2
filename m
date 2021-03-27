From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.micawber: 0.5.2 -> 0.5.3
Date: Sat, 27 Mar 2021 13:35:37 +0000
Message-ID: <117706.r622650200@nixpkgs.nixlore.dev>
In-Reply-To: <117706@nixpkgs.nixlore.dev>
References: <117706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117706#pullrequestreview-622650200
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117706#issuecomment-808733944)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117706/results/python38Packages.micawber/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import micawber
>>> providers = micawber.bootstrap_basic()
>>> providers.request('http://www.youtube.com/watch?v=54XHDUOHuzU')
{'title': 'Future Crew - Second Reality demo - HD', 'author_name': 'Pascal Brax', 'author_url': 'https://www.youtube.com/c/PascalBrax',
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
