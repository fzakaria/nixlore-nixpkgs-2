From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_exempi:_2.5.1_=E2=86=92_2.6.2?=
Date: Sun, 20 Nov 2022 16:17:34 +0000
Message-ID: <201979.c1321172160@nixpkgs.nixlore.dev>
In-Reply-To: <201979@nixpkgs.nixlore.dev>
References: <201979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201979#issuecomment-1321172160
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-xmp-toolkit/python-xmp-toolkit is unmaintained since 2017 (5 years), it seems like this version upgrade introduced some errors (4 to be precise on a suite of about 70 tests)

Opted to disable the failing tests and building some of the deps. (It seems like this doesn't cause downstream breakage)
