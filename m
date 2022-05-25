From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: add patch: use qt.conf from NIXOS_QT_CONF
Date: Wed, 25 May 2022 05:31:25 +0000
Message-ID: <174306.c1136744662@nixpkgs.nixlore.dev>
In-Reply-To: <174306@nixpkgs.nixlore.dev>
References: <174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174306#issuecomment-1136744662
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i thought about `NIX_QT_CONF` but ...

`QT_CONF` is not used by qt, and [may be implemented by qt](https://bugreports.qt.io/browse/QTBUG-58637) in the future (with the same/similar strategy)

`QT_CONF` is used in only [a few other places](https://grep.app/search?q=QT_CONF&case=true&words=true), mostly with the same meaning: path to the `qt.conf` file
