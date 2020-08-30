From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane doesn't see sane-airscan
Date: Sun, 30 Aug 2020 12:30:36 +0000
Message-ID: <96635.c683414843@nixpkgs.nixlore.dev>
In-Reply-To: <96635@nixpkgs.nixlore.dev>
References: <96635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96635#issuecomment-683414843
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks all! It detects scanner after restart. Sorry I didn't try, I am long term user of Linux so I almost forget that restart may sometime help :) It is detected only when running as root, but I remember some tip in NixOS wiki about that.

But my scanner doesn't work out of the box even it is detected:

```
[root@nixos nixpkgs]# scanimage -L
device `airscan:w0:Xerox WorkCentre 3025 (XRX9C934E3E92AF)' is a WSD Xerox WorkCentre 3025 (XRX9C934E3E92AF) WSD network scanner
```

It connects, scanner is scanning, but xsane complains: Error during read: Error during device I/O.
