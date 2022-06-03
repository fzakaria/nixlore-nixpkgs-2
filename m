From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Fri, 03 Jun 2022 07:18:07 +0000
Message-ID: <175510.c1145664948@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1145664948
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for qmake see https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1107636469

i guess #169296 does not work here,
as qmake can use different settings for itself (`dirname("qmake")+"/qt.conf"`)
versus for the project to build (`qmake -qtconf /path/to/qt.conf`)

... or `QMAKESPEC=/path/to/qmake.conf qmake`?

edit:

> it still fails to find the spec files, which _doesn't_ happen with my copy hack

wdym?
