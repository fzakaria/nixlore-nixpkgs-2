From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpeditor: init at 6.10.1
Date: Sun, 05 Dec 2021 13:26:12 +0000
Message-ID: <148304.c986230196@nixpkgs.nixlore.dev>
In-Reply-To: <148304@nixpkgs.nixlore.dev>
References: <148304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148304#issuecomment-986230196
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sure cpeditor can be built on Mac，It seems to be a problem with the QT version.
This enum(Qt::SkipEmptyParts) was introduced in Qt 5.14, and it shoud be "QString::SkipEmptyParts" in old version.
https://doc.qt.io/qt-5/qt.html#SplitBehaviorFlags-enum

I don't use darwin, can't guarantee to solve the problem
