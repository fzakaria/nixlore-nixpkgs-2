From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.adafruit-platformdetect: 3.4.0 -> 3.4.1
Date: Fri, 26 Mar 2021 11:23:07 +0000
Message-ID: <117682.c808135978@nixpkgs.nixlore.dev>
In-Reply-To: <117682@nixpkgs.nixlore.dev>
References: <117682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117682#issuecomment-808135978
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
ew/pr-117682/results/python38Packages.adafruit-platformdetect/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from adafruit_platformdetect import Detector
>>> detector = Detector()
>>> print("Board id: ", detector.board.id)
Board id:  GENERIC_LINUX_PC
```
