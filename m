From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.adafruit-platformdetect: 2.28.0 -> 3.0.0
Date: Fri, 05 Feb 2021 15:30:50 +0000
Message-ID: <112033.r584446889@nixpkgs.nixlore.dev>
In-Reply-To: <112033@nixpkgs.nixlore.dev>
References: <112033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112033#pullrequestreview-584446889
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112033#issuecomment-774102145)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-112033/results/python38Packages.adafruit-platformdetect]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from adafruit_platformdetect import Detector
>>> detector = Detector()
>>> print("Chip id: ", detector.chip.id)
Chip id:  GENERIC_X86
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
