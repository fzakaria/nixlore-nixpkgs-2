From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Fri, 24 Jun 2022 12:06:07 +0000
Message-ID: <177530.c1165508291@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1165508291
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in https://github.com/milahu/qmake2cmake/commit/edfcd13e4c84017634a48debcb8ef1b04a86c760 and https://github.com/milahu/qmake2cmake/commit/611a3738860b1997d279f077814b3c59949f50fb

pyqt-builder breaks with pyqt5
&rarr; add separate toolchain (pyqt6-builder + sip-pyqt6) to build pyqt6, to avoid pyqt5 rebuilds

[sip-pyqt6](https://pypi.org/project/sip/) is something different than [pyqt6_sip](https://pypi.org/project/PyQt6-sip/)

added `qutebrowser-qt6`
