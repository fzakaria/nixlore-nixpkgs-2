From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Thu, 07 Jul 2022 18:59:03 +0000
Message-ID: <178171.c1178083586@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1178083586
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not clear to me why this worked before merging.

see the condition `ulimitOutput LESS 4096`

edit:

similar upstream issue https://bugreports.qt.io/browse/QTBUG-97568
my failed attempts to send patches to gerrit https://codereview.qt-project.org/c/qt/qtbase/+/378519

in this case, i guess upstream would accept a patch
