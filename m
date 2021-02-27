From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.adafruit-platformdetect: 3.1.1 -> 3.2.0
Date: Sat, 27 Feb 2021 07:59:11 +0000
Message-ID: <114531.r600116716@nixpkgs.nixlore.dev>
In-Reply-To: <114531@nixpkgs.nixlore.dev>
References: <114531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114531#pullrequestreview-600116716
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114531#issuecomment-787032300)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114531/results/python38Packages.adafruit-platformdetect/lib/python3.8]$ python
Python 3.7.10 (default, Feb 16 2021, 02:11:57) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from adafruit_platformdetect import Detector
>>> detector = Detector()
>>> print("Board id: ", detector.board.id)
Board id:  GENERIC_LINUX_PC
>>> print("Chip id: ", detector.chip.id)
Chip id:  GENERIC_X86
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
