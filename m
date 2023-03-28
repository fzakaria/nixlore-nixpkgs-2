From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `plasmashell -v` segfaults
Date: Tue, 28 Mar 2023 23:22:59 +0000
Message-ID: <220168.c1487730651@nixpkgs.nixlore.dev>
In-Reply-To: <220168@nixpkgs.nixlore.dev>
References: <220168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220168#issuecomment-1487730651
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reproduced in kdenlive https://github.com/NixOS/nixpkgs/issues/223654. This seems to be more of a libQt5DBus issue (has to do with futex?), see in previous comment the report to Qt https://bugreports.qt.io/browse/QTBUG-112258. Notifying the mainteners for qtbase @qknight @ttuegel @periklis @bkchr
