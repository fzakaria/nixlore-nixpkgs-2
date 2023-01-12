From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Thu, 12 Jan 2023 15:57:18 +0000
Message-ID: <157862.c1380608212@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-1380608212
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per [70f3863](https://github.com/NixOS/nixpkgs/commit/70f3863540a8c6350b92b93cb5c13a66e54200d2) it seems like it's okay to refer to the systemwide one -- my read of this is that something QGIS is calling in Qt is leading to this crashing during the invocation of `QGuiApplicationPrivate::createPlatformIntegration()`. @LnL7 or @worldofpeace do either of you have a hunch?

@willcohen , quite old but maybe - https://bugreports.qt.io/browse/QTBUG-48015
