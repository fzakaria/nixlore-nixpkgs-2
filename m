From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook wraps dylibs in macOS app bundles
Date: Mon, 15 Aug 2022 15:59:07 +0000
Message-ID: <186653.c1215232301@nixpkgs.nixlore.dev>
In-Reply-To: <186653@nixpkgs.nixlore.dev>
References: <186653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186653#issuecomment-1215232301
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All app bundles have their main executable in `Name.app/Contents/MacOS/Name`, maybe we could replace `"$prefix/Applications" "$prefix/"*.app` with something like `"$prefix/Applications/"*.app"/Contents/MacOS"` or just `*.app"/Contents/MacOS"`?

Seems reasonable to me.
