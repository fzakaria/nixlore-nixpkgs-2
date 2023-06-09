From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: update patches
Date: Fri, 09 Jun 2023 09:42:23 +0000
Message-ID: <234600.c1584285620@nixpkgs.nixlore.dev>
In-Reply-To: <234600@nixpkgs.nixlore.dev>
References: <234600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234600#issuecomment-1584285620
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are three(ish) different "branches" of Qt5:

- the Qt Company commercial releases, currently on [5.15.14](https://www.qt.io/blog/commercial-lts-qt-5.15.14-released), available only to commercial customers
- the Qt Company open source drops, currently on [5.15.10](https://lists.qt-project.org/pipermail/announce/2023-June/000418.html), released a year (roughly) after the matching commercial release
- the KDE patchset, currently on [5.15.9 + patches](https://invent.kde.org/qt/qt/qtbase/-/tree/kde/5.15), based on the Qt Company open source drop + security fixes, backports from 6.x branches and other things like that

We track the KDE patchset, as recommended by KDE people. They will likely rebase on 5.15.10 in the coming days, and then we can update to that.

Also, the 5.15.10 source drop happened two days ago, so after this change was merged.
